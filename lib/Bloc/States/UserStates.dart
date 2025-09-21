import 'package:tenders/models/User.dart';

abstract class Userstates {}

class UserInitialState extends Userstates {}

class UserLoadingState extends Userstates {}

class UsersLoaded extends Userstates {
  final List<User> users;
  final List<String> selectedUserIds;
  final int hour;

  UsersLoaded(this.users, {this.selectedUserIds = const [], this.hour = 0});

  UsersLoaded copyWith({
    List<User>? users,
    List<String>? selectedUserIds,
    int? hour,
  }) {
    return UsersLoaded(
      users ?? this.users,
      selectedUserIds: selectedUserIds ?? this.selectedUserIds,
      hour: hour ?? this.hour,
    );
  }
}

class UsersFailure extends Userstates {
  final String users;
  UsersFailure(this.users);
}
