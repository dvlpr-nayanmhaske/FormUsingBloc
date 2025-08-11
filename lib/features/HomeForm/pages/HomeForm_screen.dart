import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:form/core/extensions/heightBox.dart';
import 'package:form/core/extensions/widgetextension.dart';
import 'package:form/features/HomeForm/bloc/HomeForm_bloc.dart';
import 'package:form/features/HomeForm/pages/demo_page.dart';

class HomeFormScreen extends StatefulWidget {
  const HomeFormScreen({super.key});

  @override
  State<HomeFormScreen> createState() => _HomeFormScreenState();
}

class _HomeFormScreenState extends State<HomeFormScreen> {
  late final HomeFormBloc bloc;
  String? selectedVehicle;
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
        padding: EdgeInsets.all(24),
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              heightBox(50),
              BlocBuilder<HomeFormBloc, HomeFormState>(
                builder: (context, state) {
                  if (state is PickImageLoadingState) {
                    return CircularProgressIndicator();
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
                                  context.read<HomeFormBloc>().add(
                                    RemoveImageEvent(),
                                  );
                                },
                                icon: Icon(Icons.close),
                              ),
                            ),
                          ],
                        )
                      : GestureDetector(
                          onTap: () {
                            context.read<HomeFormBloc>().add(PickImgaeEvent());
                          },
                          child: Container(
                            height: 150,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(width: 2),
                            ),
                            child: Icon(Icons.upload_file),
                          ),
                        );
                },
              ),

              heightBox(20),
              TextField(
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
                  ), // Default border
                ),
              ),
              heightBox(20),
              TextField(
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
                  ), // Default border
                ),
              ),
              heightBox(20),
              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(15),
                ),
                height: 100,
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Available"),
                    BlocBuilder<HomeFormBloc, HomeFormState>(
                      buildWhen: (previous, current) =>
                          current is ToggleUpdatedState,
                      builder: (context, state) {
                        if (state is ToggleUpdatedState) {}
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
                padding: EdgeInsets.all(15),
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("For Vehicle Type"),

                    BlocBuilder<HomeFormBloc, HomeFormState>(
                      buildWhen: (previous, current) =>
                          current is SelectVehicleTypeEventState,
                      builder: (context, state) {
                        return Row(
                          children: [
                            Text("Four wheeler"),
                            Checkbox(
                              value: bloc.vehicleTypes.contains("Four wheeler"),
                              onChanged: (value) {
                                bloc.add(
                                  SelectVehicleTypeEvent(value: "Four wheeler"),
                                );
                              },
                            ),
                            widthBox(10),
                            Text("two wheeler"),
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
                  Text("For service Type"),

                  BlocBuilder<HomeFormBloc, HomeFormState>(
                    buildWhen: (previous, current) =>
                        current is SelectServiceTypeEventState,
                    builder: (context, state) {
                      return Row(
                        children: [
                          Text("doorstep"),
                          Checkbox(
                            value: bloc.serviceTypes.contains("doorstep"),
                            onChanged: (value) {
                              bloc.add(
                                SelectServiceTypeEvent(value: "doorstep"),
                              );
                            },
                          ),
                          widthBox(10),
                          Text("garaj"),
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
              BlocBuilder<HomeFormBloc, HomeFormState>(
                buildWhen: (previous, current) =>
                    current is SelectVehicleTypeEventState,
                builder: (context, state) {
                  if (bloc.vehicleTypes.contains("Four wheeler")) {
                    return Container(
                      padding: EdgeInsets.all(16),

                      width: double.infinity,

                      decoration: BoxDecoration(
                        border: Border.all(),
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Add Four wheeler Type",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          heightBox(10),
                          Center(
                            ///THis is my widegt ok i want like when i press my add button at that time this particular widget i want to add my like 2 type 3 type you show this particula center widget
                            child: BlocBuilder<HomeFormBloc, HomeFormState>(
                              builder: (context, state) {
                                return SizedBox(
                                  width: double.infinity,
                                  child: ListView.builder(
                                    physics: NeverScrollableScrollPhysics(),
                                    padding: EdgeInsets.all(0),
                                    itemCount: bloc.durationPrice.length,
                                    shrinkWrap: true,
                                    itemBuilder: (context, index) => Container(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "${index + 1}.Type",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                ),
                                              ),
                                              IconButton(
                                                onPressed: () {
                                                  bloc.add(
                                                    DeleteDurationPriceEvent(
                                                      value: index,
                                                    ),
                                                  );
                                                },
                                                icon: Icon(
                                                  Icons.delete,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                          DropdownButtonFormField<String>(
                                            decoration: InputDecoration(
                                              labelText: 'Four Wheeler Type',
                                              border: OutlineInputBorder(),
                                            ),
                                            value: selectedVehicle,
                                            items: fourWheelerTypes.map((type) {
                                              return DropdownMenuItem(
                                                value: type,
                                                child: Text(type),
                                              );
                                            }).toList(),
                                            onChanged: (value) {},
                                          ),
                                          heightBox(5),
                                          Text(
                                            "At Garaj",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: TextField(
                                                  decoration: InputDecoration(
                                                    hintText: 'Price',
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                        ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                                color: Colors
                                                                    .black,
                                                                width: 2,
                                                              ),
                                                        ),
                                                    border: OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: Colors.black,
                                                        width: 2,
                                                      ),
                                                    ), // Default border
                                                  ),
                                                ),
                                              ),
                                              widthBox(10),
                                              Expanded(
                                                child: TextField(
                                                  decoration: InputDecoration(
                                                    hintText: 'Duration',
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                        ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                                color: Colors
                                                                    .black,
                                                                width: 2,
                                                              ),
                                                        ),
                                                    border: OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: Colors.black,
                                                        width: 2,
                                                      ),
                                                    ), // Default border
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),

                                          BlocBuilder<
                                            HomeFormBloc,
                                            HomeFormState
                                          >(
                                            builder: (context, state) {
                                              if (bloc.serviceTypes.contains(
                                                "doorstep",
                                              )) {
                                                return Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    heightBox(10),
                                                    Text(
                                                      "At Doorstep",
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 16,
                                                      ),
                                                    ),
                                                    heightBox(10),
                                                    Row(
                                                      children: [
                                                        Expanded(
                                                          child: TextField(
                                                            decoration: InputDecoration(
                                                              hintText: 'Price',
                                                              enabledBorder:
                                                                  OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                          color:
                                                                              Colors.black,
                                                                        ),
                                                                  ),
                                                              focusedBorder:
                                                                  OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                          color:
                                                                              Colors.black,
                                                                          width:
                                                                              2,
                                                                        ),
                                                                  ),
                                                              border: OutlineInputBorder(
                                                                borderSide:
                                                                    BorderSide(
                                                                      color: Colors
                                                                          .black,
                                                                      width: 2,
                                                                    ),
                                                              ), // Default border
                                                            ),
                                                          ),
                                                        ),
                                                        widthBox(10),
                                                        Expanded(
                                                          child: TextField(
                                                            decoration: InputDecoration(
                                                              hintText:
                                                                  'Duration',
                                                              enabledBorder:
                                                                  OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                          color:
                                                                              Colors.black,
                                                                        ),
                                                                  ),
                                                              focusedBorder:
                                                                  OutlineInputBorder(
                                                                    borderSide:
                                                                        BorderSide(
                                                                          color:
                                                                              Colors.black,
                                                                          width:
                                                                              2,
                                                                        ),
                                                                  ),
                                                              border: OutlineInputBorder(
                                                                borderSide:
                                                                    BorderSide(
                                                                      color: Colors
                                                                          .black,
                                                                      width: 2,
                                                                    ),
                                                              ), // Default border
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                );
                                              }
                                              return SizedBox.shrink();
                                            },
                                          ),
                                        ],
                                      ),
                                    ).borderBox,
                                  ),
                                );
                              },
                            ),
                          ),

                          heightBox(20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton.filled(
                                /// on pressing this particular add button ok
                                style: ButtonStyle(
                                  backgroundColor: WidgetStatePropertyAll(
                                    Colors.black,
                                  ),
                                ),
                                onPressed: () {
                                  bloc.add(AddDurationAndPriceEvent());
                                },
                                icon: Icon(Icons.add),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }
                  return SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
