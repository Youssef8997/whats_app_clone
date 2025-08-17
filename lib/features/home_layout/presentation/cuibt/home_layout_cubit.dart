import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

import '../../../home/presentation/pages/home_screen.dart';
import '../../../status/presentation/pages/status.dart';

part 'home_layout_state.dart';

class HomeLayoutCubit extends Cubit<HomeLayoutState> {
  HomeLayoutCubit() : super(HomeLayoutInitial());
  List<Widget> screens=const[
    HomeScreen(),
    StatusScreen(),
];
  int screenIndex=0;
  void toggleScreenIndex(int index){
    screenIndex=index;
    emit(ChangeIndexState());
  }
}
