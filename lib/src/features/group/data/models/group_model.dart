import 'package:hajjmate/src/features/group/domain/entities/group.dart';

class GroupModel {
  final Group group;

  const GroupModel(this.group);

  factory GroupModel.fromMap({
    required String id,
    required Map<String, dynamic> map,
  }) {
    return GroupModel(
      Group(
        id: id,
        name: map['name'] as String,
        joinCode: map['joinCode'] as String,
        leaderId: map['leaderId'] as String,
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': group.name,
      'joinCode': group.joinCode,
      'leaderId': group.leaderId,
    };
  }
}
