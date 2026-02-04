import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';


import '../../../../../shared/state_management/auth_status.dart';

import '../../../../../shared/state_management/state_change_notifier.dart';
import '../../../domain/entities/auth_method.dart';
import '../../../domain/repositories/auth_repository.dart';
import '../../../../../shared/state_management/bloc_message_handling/message_handling.dart';
import '../../../../../shared/state_management/bloc_status.dart';

part 'auth_event.dart';
part 'auth_state.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class AuthBloc extends Bloc<AuthEvent, AuthState> with BlocMessageHandling<AuthEvent, AuthState>, StateChangeNotifierMixin<AuthState> {
  final AuthRepository _authRepository;

  AuthBloc(this._authRepository) : super(const AuthState()) {
    on<_OnUpdateState>(_onOnUpdateState);
    on<OnValidateJwt>(_onOnValidateJwt);
    on<OnSetAuthenticated>(_onOnSetAuthenticated);
    on<OnLogout>(_onOnLogout);
  }
  // -----------------------------------------------------
  void _onOnUpdateState(_OnUpdateState event, Emitter<AuthState> emit) {
    emit(event.state);
  }
  // -----------------------------------------------------
  @override
  void clearMessage() {
    add(_OnUpdateState(state.copyWith(message: '', messageType: MessageType.none)));
  }
  // -----------------------------------------------------
  void _onOnValidateJwt(
    OnValidateJwt event,
    Emitter<AuthState> emit,
  ) async {
    await waitForNextState(()=> emit(state.copyWith( authStatus: AuthStatusType.authValidatingJWT )));

    final result = await _authRepository.validateJwt();
    if ( result ) {
      emit(state.copyWith( authStatus: AuthStatusType.authAuthenticated ));
    }else{
      emit(state.copyWith( authStatus: AuthStatusType.authLogin ));
    }
  }
  // -----------------------------------------------------
  void _onOnSetAuthenticated(
    OnSetAuthenticated event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(
      authStatus: AuthStatusType.authAuthenticated,
      status: const {BlocStatusType.success},
    ));
  }
  // -----------------------------------------------------
  void _onOnLogout(
    OnLogout event,
    Emitter<AuthState> emit,
  ) async {
    await _authRepository.signOut( state.authMethod );

    emit(state.copyWith(
      authStatus: AuthStatusType.authUnauthenticated,
      status: const {BlocStatusType.success},
    ));
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~