import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/firebase_service.dart';
import '../../models/user_model.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthStarted>(_onAuthStarted);
    on<AuthLoginRequested>(_onAuthLoginRequested);
    on<AuthSignupRequested>(_onAuthSignupRequested);
    on<AuthLogoutRequested>(_onAuthLogoutRequested);
  }

  Future<void> _onAuthStarted(
    AuthStarted event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      final user = FirebaseService.currentUser;
      if (user != null) {
        final userData = await FirebaseService.getUserData(user.uid);
        if (userData != null) {
          final userModel = UserModel.fromMap(userData);
          emit(AuthAuthenticated(user: userModel));
        } else {
          emit(AuthUnauthenticated());
        }
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      final userCredential = await FirebaseService.signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );

      if (userCredential?.user != null) {
        final userData = await FirebaseService.getUserData(
          userCredential!.user!.uid,
        );
        if (userData != null) {
          final userModel = UserModel.fromMap(userData);
          emit(AuthAuthenticated(user: userModel));
        } else {
          emit(AuthError(message: 'User data not found'));
        }
      } else {
        emit(AuthError(message: 'Login failed'));
      }
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthSignupRequested(
    AuthSignupRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      final userCredential =
          await FirebaseService.createUserWithEmailAndPassword(
            email: event.email,
            password: event.password,
            name: event.name,
            role: event.role,
          );

      if (userCredential?.user != null) {
        final userData = await FirebaseService.getUserData(
          userCredential!.user!.uid,
        );
        if (userData != null) {
          final userModel = UserModel.fromMap(userData);
          emit(AuthAuthenticated(user: userModel));
        } else {
          emit(AuthError(message: 'User data not found'));
        }
      } else {
        emit(AuthError(message: 'Signup failed'));
      }
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onAuthLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      await FirebaseService.signOut();
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }
}
