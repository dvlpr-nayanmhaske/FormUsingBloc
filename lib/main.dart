import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:form/features/HomeForm/bloc/HomeForm_bloc.dart';
import 'package:form/features/HomeForm/pages/HomeForm_screen.dart';

void main() {
  runApp(const CarBuddyForrm());
}

class CarBuddyForrm extends StatelessWidget {
  const CarBuddyForrm({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiBlocProvider(
        providers: [BlocProvider(create: (context) => HomeFormBloc())],
        child: HomeFormScreen(),
      ),
    );
  }
}
