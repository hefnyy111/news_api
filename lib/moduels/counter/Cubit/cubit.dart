// moduels/counter/Cubit/cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_api/moduels/counter/Cubit/states.dart';

class CounterCubit extends Cubit<CounterStates>
{
  CounterCubit() : super(CounterInitialState());

  static CounterCubit get(context) => BlocProvider.of(context);

  int count = 0;

  add()
  {
    count ++;

    emit(CounterPlusState(count.toString()));
  }

  minus()
  {
    count --;

    emit(CounterMinusState());
  }
}