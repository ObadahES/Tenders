abstract class OffersStates {}
class OfferInitialState extends OffersStates {}
class OfferLoadingState extends OffersStates {}
class OfferSuccessState extends OffersStates {}
class OffersErrorState extends OffersStates {
  final String error;
  OffersErrorState(this.error);
}