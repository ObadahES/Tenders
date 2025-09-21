abstract class AdsStates {}

class AdsInitial extends AdsStates {}

class AdsLoading extends AdsStates {}

class AdsSuccess extends AdsStates {
  var ads;
  AdsSuccess(this.ads);
}

class AdsFailed extends AdsStates {
  String message;
  AdsFailed(this.message);
}

abstract class NotifyingStates {}

class NotifyingInitial extends NotifyingStates {}

class NotifyLoading extends NotifyingStates {}

class NotifySuccess extends NotifyingStates {
  String message;
  NotifySuccess(this.message);
}

class NotifyFailed extends NotifyingStates {
  String message;
  NotifyFailed(this.message);
}
