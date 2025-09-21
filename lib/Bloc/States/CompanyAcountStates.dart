abstract class CompanyAccountStates {}

class CompanyAccountInitial extends CompanyAccountStates {}

class CompanyAccountLoading extends CompanyAccountStates {}

class CompanyAccountSuccess extends CompanyAccountStates {
  String message;
  CompanyAccountSuccess(this.message);
}

class CompanyAccountFailed extends CompanyAccountStates {
  String message;
  CompanyAccountFailed(this.message);
}
