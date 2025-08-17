import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whats_app_clone/features/home_layout/presentation/cuibt/home_layout_cubit.dart';

extension Cuibt on BuildContext {
  HomeLayoutCubit get homeLayoutCubit {
    return read<HomeLayoutCubit>();
  }
}





