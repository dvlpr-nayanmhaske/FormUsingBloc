part of 'HomeForm_bloc.dart';

sealed class HomeFormState extends Equatable {
  const HomeFormState();

  @override
  List<Object> get props => [];

  copyWith({required bool isSelected}) {}
}

final class HomeFormInitial extends HomeFormState {}

class PickImageStates extends HomeFormState {}

class PickImageLoadingState extends PickImageStates {}

class PickImageSuccessState extends PickImageStates {
  final String imagePath;

  PickImageSuccessState({required this.imagePath});
  @override
  List<Object> get props => [imagePath];
}

class PickImageErrorState extends PickImageStates {
  final String error;
  final DateTime _dateTime = DateTime.now();
  PickImageErrorState({required this.error});
  @override
  List<Object> get props => [error, _dateTime];
}
//==========================Toggle Button States =====================//

class ToggleUpdatedState extends HomeFormState {
  final DateTime _dateTime = DateTime.now();

  @override
  List<Object> get props => [_dateTime];
}

class SelectVehicleTypeEventState extends HomeFormState {
  final DateTime _dateTime = DateTime.now();
  @override
  List<Object> get props => [_dateTime];
}

class SelectServiceTypeEventState extends HomeFormState {
  final DateTime _dateTime = DateTime.now();
  @override
  List<Object> get props => [_dateTime];
}

//==========================Toggle Button States =====================//

class UpdatedDurationAndPriceState extends HomeFormState {
  final DateTime _dateTime = DateTime.now();
  @override
  // TODO: implement props
  List<Object> get props => [_dateTime];
}
