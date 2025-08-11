import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:form/core/objects_class.dart';
import 'package:image_picker/image_picker.dart';

part 'HomeForm_event.dart';
part 'HomeForm_state.dart';

class HomeFormBloc extends Bloc<HomeFormEvent, HomeFormState> {
  final ImagePicker _picker = ImagePicker();
  bool isSelectd = true;

  List<String> vehicleTypes = [];
  List<Durationandprice> durationPrice = [];
  List<String> serviceTypes = ["garaj"];
  HomeFormBloc() : super(HomeFormInitial()) {
    on<PickImgaeEvent>(_pickImage);
    on<RemoveImageEvent>(_removeImage);
    on<ToggleSwitchEvent>(_toggle);
    on<SelectVehicleTypeEvent>(_selectVehicleTypeEvent);
    on<SelectServiceTypeEvent>(_selectServiceTypeEvent);
    on<AddDurationAndPriceEvent>(_addDurationPrice);
    on<DeleteDurationPriceEvent>(_deleteDurationPrice);
  }

  FutureOr<void> _selectVehicleTypeEvent(SelectVehicleTypeEvent event, emit) {
    if (vehicleTypes.contains(event.value)) {
      vehicleTypes.remove(event.value);
    } else {
      vehicleTypes.add(event.value);
    }
    emit(SelectVehicleTypeEventState());
  }

  _pickImage(PickImgaeEvent event, Emitter emit) async {
    try {
      emit(PickImageLoadingState());
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        emit(PickImageSuccessState(imagePath: image.path));
      } else {
        emit(PickImageErrorState(error: "NO images selectd"));
      }
    } catch (e) {
      emit(PickImageErrorState(error: e.toString()));
    }
  }

  _removeImage(RemoveImageEvent event, Emitter emit) {
    emit(HomeFormInitial());
  }

  _toggle(ToggleSwitchEvent event, Emitter emit) {
    isSelectd = !isSelectd;
    emit(ToggleUpdatedState());
  }

  _selectServiceTypeEvent(SelectServiceTypeEvent event, Emitter emit) {
    if (serviceTypes.contains(event.value)) {
      serviceTypes.remove(event.value);
    } else {
      serviceTypes.add(event.value);
    }
    emit(SelectServiceTypeEventState());
  }

  _addDurationPrice(AddDurationAndPriceEvent event, Emitter emit) {
    durationPrice.add(Durationandprice());
    emit(UpdatedDurationAndPriceState());
  }

  _deleteDurationPrice(DeleteDurationPriceEvent event, Emitter emit) {
    durationPrice.removeAt(event.value);
    emit(UpdatedDurationAndPriceState());
  }
}
