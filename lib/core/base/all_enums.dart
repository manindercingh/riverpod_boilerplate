enum SocialMediaType { google, apple, instagram }

enum TripStatus { ongoing, upcoming, completed, cancelled }

enum HomeViewStates { defaultState, nearbyDrivers, bookingConfirmed }

enum ActivePanelType {
  none,
  // recommendedPrice,
  raiseBudget,
  // findingDriver,
  scheduleLater,
  bookingConfirmed,
  cancelRide,
  rideCancelled,
}

enum RideFlowState { preBooking, searchingDriver, rideAccepted }

enum CardType { visa, mastercard, amex, discover, unknown }

enum AddressPickerType { country, state, city }

enum PaymentMethod { creditCard, debitCard, cash }
