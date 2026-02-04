import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';


import '../../../../../../core/logging/app_logger.dart';
import '../../../../../shared/geodata/data/country_language.dart';
import '../../../../../shared/inputs/inputs.dart';
import '../../../../../shared/state_management/auth_status.dart';
import '../../../../../shared/state_management/bloc_message_handling/message_handling.dart';
import '../../../../../shared/state_management/bloc_status.dart';

part 'fb_phone_auth_event.dart';
part 'fb_phone_auth_state.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class FBPhoneAuthBloc extends Bloc<FBPhoneAuthEvent, FBPhoneAuthState> with
  BlocMessageHandling<FBPhoneAuthEvent, FBPhoneAuthState>,
  AppLoggerMixin
{
  // -----------------------------------------------------
  FBPhoneAuthBloc() : super(const FBPhoneAuthState()) {
    on<_OnUpdateState>      (_onOnUpdateState);
    on<OnUpdateFormFields>  (_onOnUpdateFormFields);
    on<OnSentSmsRequest>    (_onOnSentSmsRequest);
    on<OnValidateOTP>       (_onOnValidateOTP);
    on<OnValidatePhoneAuthentication>(_onOnValidatePhoneAuthentication);
  }
  // -----------------------------------------------------
  void _onOnUpdateState(
    _OnUpdateState event,
    Emitter<FBPhoneAuthState> emit,
  ) async {
    emit(event.state);
  }
  // -----------------------------------------------------
  @override
  void clearMessage() {
    add(_OnUpdateState(state.copyWith(message: '', messageType: MessageType.none)));
  }
  // -----------------------------------------------------
  void _onOnValidatePhoneAuthentication(
    OnValidatePhoneAuthentication event,
    Emitter<FBPhoneAuthState> emit,
  ) async {
    final user = FirebaseAuth.instance.currentUser;
    if ( user != null ) {
      add(_OnUpdateState(state.copyWith(
        status: {BlocStatusType.success},
        authStatus: AuthStatusType.authAuthenticated,
      )));
    }else{
      add(_OnUpdateState(state.copyWith(
        status: {BlocStatusType.success},
        authStatus: AuthStatusType.authLogin,
      )));
    }
  }
  // -----------------------------------------------------
  void _onOnUpdateFormFields(
    OnUpdateFormFields event,
    Emitter<FBPhoneAuthState> emit,
  ) async {
    final phoneNumber = state.phoneNumber.copyWith( value: event.phoneNumber );

    emit(state.copyWith(
      phoneNumber : phoneNumber,
      dialCode    : event.dialCode,
      name        : state.name.copyWith( value: event.name ),
      otp         : state.otp.copyWith( value: event.otp ),
    ));
  }
  // -----------------------------------------------------
  void _onOnSentSmsRequest(
    OnSentSmsRequest event,
    Emitter<FBPhoneAuthState> emit,
  ) async {
    emit(state.copyWith(status: {BlocStatusType.loading}));

    final phoneNumber = state.dialCode.dialCode + state.phoneNumber.value;
    // final result = await _signInWithPhoneNumber(SignInPhoneParams(phoneNumber: phoneNumber));

    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: _verificationCompleted,
      verificationFailed: _verificationFailed,
      codeSent: _codeSent,
      timeout: const Duration(seconds: 60),
      codeAutoRetrievalTimeout: _codeAutoRetrievalTimeout,
    );
  }
  // -----------------------------------------------------
  /// Este evento solo se ejecuta en dispositivos Android que admitan la resolución automática de código SMS
  void _verificationCompleted(PhoneAuthCredential credential) async {
    log(messages: ['Verification completed: $credential']);
    await FirebaseAuth.instance.signInWithCredential(credential);

    add(_OnUpdateState(state.copyWith(
      status: {BlocStatusType.success},
      message: 'Phone number verified successfully',
      messageType: MessageType.info,
    )));
  }
  // -----------------------------------------------------
  void _verificationFailed(FirebaseAuthException e) async {
    log(messages: ['Verification failed: ${e.message}']);
    add (_OnUpdateState(state.copyWith(
      status: {BlocStatusType.failure},
      message: e.message ?? 'Phone number verification failed',
      messageType: MessageType.error,
    )));
  }
  // -----------------------------------------------------
  void _codeSent(String verificationId, int? resendToken) async {
    log(messages: ['Code sent: $verificationId']);

    add(_OnUpdateState(state.copyWith(
      status         : {BlocStatusType.success},
      authStatus     : AuthStatusType.authValidatingPhone,
      verificationId : verificationId,
      message        : 'SMS code sent to ${state.phoneNumber.value}',
      messageType    : MessageType.info,
    )));
  }
  // -----------------------------------------------------
  /*
    Este evento se activa cuando el teléfono del usuario, por alguna razón,
    no pudo leer el SMS que Firebase envió para la verificación automática.

    Al activarse este evento, debes pedir al usuario que ingrese manualmente el código de 6 dígitos que recibió por SMS.
    La variable verificationId que se pasa a este callback es la misma que se recibe en el callback codeSent,
    y la necesitarás para completar la autenticación una vez que el usuario ingrese el código.
  */
  void _codeAutoRetrievalTimeout(String verificationId) async {
    log(messages: ['Code auto-retrieval timeout: $verificationId']);
  }
  // -----------------------------------------------------
  void _onOnValidateOTP(
    OnValidateOTP event,
    Emitter<FBPhoneAuthState> emit,
  ) async {
    if ( state.verificationId.isEmpty) {
      emit(state.copyWith(
        status      : {BlocStatusType.failure},
        message     : 'Verification ID is empty. Please request a new code.',
        messageType : MessageType.error,
      ));
      return;
    }
    
    emit(state.copyWith(status: {BlocStatusType.loading}));

    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: state.verificationId,
        smsCode: state.otp.value,
      );

      // Sign the user in (or link) with the credential
      await FirebaseAuth.instance.signInWithCredential(credential);
      
      emit(state.copyWith(
        status      : {BlocStatusType.success},
        message     : 'Phone number verified successfully',
        authStatus  : AuthStatusType.authAuthenticated,
        messageType : MessageType.info,
      ));
    } on FirebaseAuthException catch (e) {
      log(messages: [
        'Code: ${e.code}',
        'Failed to sign in: ${e.message}'
      ]);
      emit(state.copyWith(
        status      : {BlocStatusType.failure},
        message     : e.message ?? 'Phone number verification failed',
        messageType : MessageType.error,
      ));
    } catch (e){
      emit(state.copyWith(
        status      : {BlocStatusType.failure},
        message     : 'Phone number verification failed',
        messageType : MessageType.error,
      ));
    }
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~