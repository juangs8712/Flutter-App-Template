import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../shared/inputs/inputs.dart';
import '../../../../../shared/state_management/auth_status.dart';
import '../../../../../shared/state_management/bloc_message_handling/message_handling.dart';
import '../../../../../shared/state_management/bloc_status.dart';
import '../../../domain/usecases/sign_in_with_email_and_password.dart';
import '../../../domain/usecases/sign_up_with_email_and_password.dart';

part 'email_auth_event.dart';
part 'email_auth_state.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class EmailAuthBloc extends Bloc<EmailAuthEvent, EmailAuthState> with BlocMessageHandling<EmailAuthEvent, EmailAuthState> {
  final SignInWithEmailAndPassword _signInWithEmailAndPassword;
  final SignUpWithEmailAndPassword _signUpWithEmailAndPassword;

  // -----------------------------------------------------
  EmailAuthBloc(this._signInWithEmailAndPassword, this._signUpWithEmailAndPassword) : super(const EmailAuthState()) {
    on<_OnUpdateState>              (_onOnUpdateState);
    on<OnUpdateEmailAuthFormFields> (_onOnUpdateEmailAuthFormFields);
    on<OnResetFormFields>           (_onOnResetFormFields);
    on<OnLoginWithEmail>            (_onOnLoginWithEmail);
    on<OnRegisterWithEmail>         (_onOnRegisterWithEmail);
  }
  // -----------------------------------------------------
  void _onOnUpdateState(_OnUpdateState event, Emitter<EmailAuthState> emit) {
    emit(event.state);
  }
  // -----------------------------------------------------
  @override
  void clearMessage() {
    add(_OnUpdateState(state.copyWith(message: '', messageType: MessageType.none)));
  }
  // -----------------------------------------------------
  void _onOnUpdateEmailAuthFormFields(
    OnUpdateEmailAuthFormFields event,
    Emitter<EmailAuthState> emit,
  ) async {
    final email           = state.email.copyWith(value: event.email);
    final password        = state.password.copyWith(value: event.password);
    final confirmPassword = state.confirmPassword.copyWith(
      value: event.confirmPassword,
      matchingPassword: password.value,
    );

    final isLoginValid = email.isValid && password.isValid;

    final newState = state.copyWith(
      name            : state.name.copyWith(value: event.name),
      email           : email,
      password        : password,
      confirmPassword : confirmPassword,
      isLoginValid    : isLoginValid,
    );
    emit(newState);
  }
  // -----------------------------------------------------
  void _onOnResetFormFields(
    OnResetFormFields event,
    Emitter<EmailAuthState> emit,
  ) async {
    emit(const EmailAuthState());
  }
  // -----------------------------------------------------
  void _onOnLoginWithEmail(
    OnLoginWithEmail event,
    Emitter<EmailAuthState> emit,
  ) async {
    emit(state.copyWith(status: {BlocStatusType.loading}));

    final result = await _signInWithEmailAndPassword.call(LoginEmailParams(email: state.email.value, password: state.password.value));

    result.fold(
      (failure) {
        emit(state.copyWith(
          status: {BlocStatusType.failure},
          authStatus: AuthStatusType.authAuthenticated,
          message: 'Login successful',
          messageType: MessageType.info,
        ));
      },
      (user) {
        emit(state.copyWith(
          status: {BlocStatusType.success},
          authStatus: AuthStatusType.authAuthenticated,
          message: 'Login successful',
          messageType: MessageType.info,
        ));
      },
    );
  }
  // -----------------------------------------------------
  void _onOnRegisterWithEmail(
    OnRegisterWithEmail event,
    Emitter<EmailAuthState> emit,
  ) async {
    emit(state.copyWith(status: {BlocStatusType.loading}));

    final result = await _signUpWithEmailAndPassword.call(SignUpEmailParams(
      email: state.email.value,
      password: state.password.value,
    ));

    result.fold(
      (failure) {
        emit(state.copyWith(
          status: {BlocStatusType.success},
          authStatus: AuthStatusType.authRegistered,
          message: 'Registration successful',
          messageType: MessageType.info,
        ));
      },
      (user) {
        emit(state.copyWith(
          status: {BlocStatusType.success},
          authStatus: AuthStatusType.authRegistered,
          message: 'Registration successful',
          messageType: MessageType.info,
        ));
      },
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~