abstract class SaveStates {}

class SaveInitial extends SaveStates {}

class SaveLoading extends SaveStates {}

class SaveFailure extends SaveStates {
  String message;
  SaveFailure(this.message);
}

class SaveSuccess extends SaveStates {
  String message;
  SaveSuccess(this.message);
}
