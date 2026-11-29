import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repos/auth_repo.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;

  AuthCubit(this.authRepo) : super(AuthInitial());

  Future<void> loginUser({
    required String username,
    required String password,
  }) async {
    emit(AuthLoading());

    final result = await authRepo.login(username: username, password: password);

    result.fold(
      (failure) => emit(AuthFailure(failure.errMessage)),
      (token) => emit(AuthSuccess(token)),
    );
  }
}
