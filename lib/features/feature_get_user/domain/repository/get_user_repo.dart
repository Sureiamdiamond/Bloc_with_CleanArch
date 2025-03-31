import '../entity/get_user_entitiy.dart';

abstract class GetUserRepo {
  Future<List<GetUserEntities>> getUser();
}