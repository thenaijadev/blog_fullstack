import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../../repositories/auth_repository.dart';

class VerifyEmailUseCase implements UseCase<void, VerifyEmailParams> {
  final AuthRepository repository;

  VerifyEmailUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(VerifyEmailParams params) async {
    return await repository.verifyEmail(params.code, params.email);
  }
}

class VerifyEmailParams {
  final String code;
  final String email;

  VerifyEmailParams({
    required this.code,
    required this.email,
  });
}

