import 'package:clean_arc_with_bloc/core/usecase/usecase.dart';
import 'package:clean_arc_with_bloc/features/feature_get_post/domain/entity/entities.dart';
import 'package:clean_arc_with_bloc/features/feature_get_post/domain/repository/repo.dart';

class GetPostUseCase implements UseCase<List<PostEntities>,void>{

  final PostRepo postRepo;
  GetPostUseCase({required this.postRepo});

  @override
  Future<List<PostEntities>> call({void params}) {
    return postRepo.getPost();
  }

  }

