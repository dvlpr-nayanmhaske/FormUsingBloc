import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:form/core/extensions/heightBox.dart';
import 'package:form/core/extensions/widgetextension.dart';
import 'package:form/features/HomeForm/bloc/HomeForm_bloc.dart';

class DemoScreen extends StatefulWidget {
  const DemoScreen({super.key});

  @override
  State<DemoScreen> createState() => _DemoScreenState();
}

class _DemoScreenState extends State<DemoScreen> {
  late final HomeFormBloc bloc;
  List<String?> selectedFourWheelers = []; // stores dropdown selections
  List<String> fourWheelerTypes = [
    'Hatchback',
    'Sedan',
    'SUV',
    'MUV',
    'Convertible',
    'Coupe',
    'Pickup Truck',
    'Van',
    'Minivan',
    'Crossover',
    'Jeep',
    'Electric Car',
    'Luxury Car',
    'Sports Car',
  ];

  @override
  void initState() {
    super.initState();
    bloc = context.read<HomeFormBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(24),
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              heightBox(50),
              BlocBuilder<HomeFormBloc, HomeFormState>(
                builder: (context, state) {
                  if (state is PickImageLoadingState) {
                    return const CircularProgressIndicator();
                  }
                  return state is PickImageSuccessState
                      ? Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              height: 150,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: FileImage(File(state.imagePath)),
                                  fit: BoxFit.cover,
                                ),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(width: 2),
                              ),
                            ),
                            Positioned(
                              right: -10,
                              top: -15,
                              child: IconButton.filled(
                                onPressed: () {
                                  bloc.add(RemoveImageEvent());
                                },
                                icon: const Icon(Icons.close),
                              ),
                            ),
                          ],
                        )
                      : GestureDetector(
                          onTap: () {
                            bloc.add(PickImgaeEvent());
                          },
                          child: Container(
                            height: 150,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(width: 2),
                            ),
                            child: const Icon(Icons.upload_file),
                          ),
                        );
                },
              ),
              heightBox(20),
              const TextField(
                decoration: InputDecoration(
                  hintText: 'Title',
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black, width: 2),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black, width: 2),
                  ),
                ),
              ),
              heightBox(20),
              const TextField(
                decoration: InputDecoration(
                  hintText: 'Description',
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black, width: 2),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black, width: 2),
                  ),
                ),
              ),
              heightBox(20),
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(15),
                ),
                height: 100,
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Available"),
                    BlocBuilder<HomeFormBloc, HomeFormState>(
                      builder: (context, state) {
                        return Switch(
                          value: bloc.isSelectd!,
                          onChanged: (value) {
                            bloc.add(ToggleSwitchEvent());
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
              heightBox(20),
              Container(
                padding: const EdgeInsets.all(15),
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("For Vehicle Type"),
                    BlocBuilder<HomeFormBloc, HomeFormState>(
                      builder: (context, state) {
                        return Row(
                          children: [
                            const Text("Four wheeler"),
                            Checkbox(
                              value: bloc.vehicleTypes.contains("Four wheeler"),
                              onChanged: (value) {
                                bloc.add(
                                  SelectVehicleTypeEvent(value: "Four wheeler"),
                                );
                              },
                            ),
                            widthBox(10),
                            const Text("two wheeler"),
                            Checkbox(
                              value: bloc.vehicleTypes.contains("two wheeler"),
                              onChanged: (value) {
                                bloc.add(
                                  SelectVehicleTypeEvent(value: "two wheeler"),
                                );
                              },
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
              heightBox(20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("For service Type"),
                  BlocBuilder<HomeFormBloc, HomeFormState>(
                    builder: (context, state) {
                      return Row(
                        children: [
                          const Text("doorstep"),
                          Checkbox(
                            value: bloc.serviceTypes.contains("doorstep"),
                            onChanged: (value) {
                              bloc.add(
                                SelectServiceTypeEvent(value: "doorstep"),
                              );
                            },
                          ),
                          widthBox(10),
                          const Text("garaj"),
                          Checkbox(
                            value: bloc.serviceTypes.contains("garaj"),
                            onChanged: (value) {
                              bloc.add(SelectServiceTypeEvent(value: "garaj"));
                            },
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ).borderBox,
              heightBox(16),

              /// Main four-wheeler section (always rebuilds)
              BlocBuilder<HomeFormBloc, HomeFormState>(
                builder: (context, state) {
                  if (bloc.vehicleTypes.contains("Four wheeler") &&
                      bloc.serviceTypes.contains("doorstep")) {
                    return Container(
                      padding: const EdgeInsets.all(16),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Add Four wheeler Type",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          heightBox(10),

                          /// Render dynamic dropdowns
                          ...selectedFourWheelers.asMap().entries.map((entry) {
                            int index = entry.key;
                            String? value = entry.value;
                            return Container(
                              width: double.infinity,
                              margin: const EdgeInsets.only(bottom: 12),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "${index + 1}. Type",
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            selectedFourWheelers.removeAt(
                                              index,
                                            );
                                          });
                                        },
                                        icon: const Icon(
                                          Icons.delete,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                  DropdownButtonFormField<String>(
                                    decoration: const InputDecoration(
                                      labelText: 'Four Wheeler Type',
                                      border: OutlineInputBorder(),
                                    ),
                                    value: value,
                                    items: fourWheelerTypes.map((type) {
                                      return DropdownMenuItem(
                                        value: type,
                                        child: Text(type),
                                      );
                                    }).toList(),
                                    onChanged: (val) {
                                      setState(() {
                                        selectedFourWheelers[index] = val;
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ).borderBox;
                          }),

                          heightBox(20),

                          /// Add button
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton.filled(
                                style: const ButtonStyle(
                                  backgroundColor: WidgetStatePropertyAll(
                                    Colors.black,
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    selectedFourWheelers.add(null);
                                  });
                                },
                                icon: const Icon(Icons.add),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
