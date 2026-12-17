import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/token_service.dart';
import '../../../data/repositories/auth_repository.dart';

class AuthState {
  final bool isLoggedIn;

  const AuthState({this.isLoggedIn = false});

  AuthState copyWith({bool? isLoggedIn}) {
    return AuthState(isLoggedIn: isLoggedIn ?? this.isLoggedIn);
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  int _generation = 0;

  AuthNotifier({AuthState? initialState})
    : super(initialState ?? const AuthState()) {
    if (initialState == null) _checkInitialState();
  }

  Future<void> _checkInitialState() async {
    final generation = ++_generation;
    final loggedOut = await TokenService.isExplicitlyLoggedOut();
    final loggedIn = !loggedOut && await TokenService.isLoggedIn();
    if (!mounted || generation != _generation) return;
    state = state.copyWith(isLoggedIn: loggedIn);
  }

  // Called after AuthRepository.login has successfully persisted a session.
  Future<void> login() async {
    final generation = ++_generation;
    final loggedIn = await TokenService.isLoggedIn();
    if (loggedIn) {
      await TokenService.setExplicitlyLoggedOut(false);
    }
    if (!mounted || generation != _generation) return;
    state = state.copyWith(isLoggedIn: loggedIn);
  }

  Future<void> logout() async {
    final generation = ++_generation;
    await TokenService.setExplicitlyLoggedOut(true);
    try {
      await AuthRepository.logout();
    } catch (_) {
      // Always clear the local session even if server logout fails.
    } finally {
      await TokenService.clearTokens();
    }
    if (!mounted || generation != _generation) return;
    state = state.copyWith(isLoggedIn: false);
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
