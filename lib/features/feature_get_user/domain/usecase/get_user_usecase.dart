import 'package:clean_arc_with_bloc/core/usecase/usecase.dart';
import 'package:clean_arc_with_bloc/features/feature_get_user/domain/entity/get_user_entitiy.dart';
import 'package:clean_arc_with_bloc/features/feature_get_user/domain/repository/get_user_repo.dart';

class GetUserUsecase implements UseCase<List<GetUserEntities> , void>{
  final GetUserRepo getUserRepo;
  GetUserUsecase({required this.getUserRepo});
  @override
  Future<List<GetUserEntities>> call({void params}) {
   return getUserRepo.getUser();
  }

}