import 'package:clean_arc_with_bloc/core/usecase/usecase.dart';
import 'package:clean_arc_with_bloc/features/feature_get_comments/domain/entity/get_comments_entity.dart';
import 'package:clean_arc_with_bloc/features/feature_get_comments/domain/repository/get_comments_repo.dart';

class GetCommentsUseCase implements UseCase<List<GetCommentsEntities> , void>{
  final GetCommentsRepo getCommentsRepo;
  GetCommentsUseCase({required this.getCommentsRepo});
  @override
  Future<List<GetCommentsEntities>> call({void params}) {
    return getCommentsRepo.getComments();
  }

}