part of 'HomeForm_bloc.dart';

sealed class HomeFormEvent extends Equatable {
  const HomeFormEvent();

  @override
  List<Object> get props => [];
}

class PickImgaeEvent extends HomeFormEvent {}

class RemoveImageEvent extends HomeFormEvent {}

class ToggleSwitchEvent extends HomeFormEvent {}

class SelectVehicleTypeEvent extends HomeFormEvent {
  final String value;

  SelectVehicleTypeEvent({required this.value});
  @override
  // TODO: implement props
  List<Object> get props => [value];
}

class SelectServiceTypeEvent extends HomeFormEvent {
  final String value;

  SelectServiceTypeEvent({required this.value});
  @override
  // TODO: implement props
  List<Object> get props => [value];
}
//==========================Add Duration and price Event =============================//

class AddDurationAndPriceEvent extends HomeFormEvent {}

class DeleteDurationPriceEvent extends HomeFormEvent {
  final int value;
  final DateTime _dateTime = DateTime.now();

  DeleteDurationPriceEvent({required this.value});
  @override
  // TODO: implement props
  List<Object> get props => [value, _dateTime];
}
