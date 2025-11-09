import 'package:dartz/dartz.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../../repositories/auth_repository.dart';

class ResendVerificationUseCase implements UseCase<void, ResendVerificationParams> {
  final AuthRepository repository;

  ResendVerificationUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ResendVerificationParams params) async {
    return await repository.resendVerificationEmail(params.email);
  }
}

class ResendVerificationParams {
  final String email;

  ResendVerificationParams({
    required this.email,
  });
}

