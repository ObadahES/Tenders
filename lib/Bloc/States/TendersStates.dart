import 'package:tenders/models/Tender.dart';

abstract class TendersStates {}

class TendersInitial extends TendersStates {}

class TendersLoading extends TendersStates {}

class TendersSuccess extends TendersStates {
  var tenders;
  TendersSuccess(this.tenders);
}

class TendersFailed extends TendersStates {
  String message;
  TendersFailed(this.message);
}

class TenderDeleteLoading extends TendersStates {}

class TenderDeleteSuccess extends TendersStates {
  String message;
  TenderDeleteSuccess(this.message);
}

class TenderDeleteFailure extends TendersStates {
  String message;
  TenderDeleteFailure(this.message);
}

class TenderAddLoading extends TendersStates {}

class TenderAddSuccess extends TendersStates {
  String message;
  TenderAddSuccess(this.message);
}

class TenderAddFailed extends TendersStates {
  String message;
  TenderAddFailed(this.message);
}

class GetSavedTendersLoaing extends TendersStates {}

class GetSavedTendersSuccess extends TendersStates {
  List<Tender> tenders;
  GetSavedTendersSuccess(this.tenders);
}

class GetSavedTendersFailure extends TendersStates {
  String message;
  GetSavedTendersFailure(this.message);
}
