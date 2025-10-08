// layout/cubit/cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_api/layout/Cubit/states.dart';
import 'package:news_api/moduels/business/business.dart';

class HomeCubit extends Cubit<HomeStates>
{
  HomeCubit() : super(HomeInitialState());

  static HomeCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;

  var myWidgets =
  [
    BusinessScreen('business'),
    BusinessScreen('sports'),
  ];

  // var selectedItems =
  // [
  //   true,
  //   false,
  // ];

  var myTitles =
  [
    'Business',
    'Sports',
  ];

  changeIndex(index)
  {
    currentIndex = index;
    //selectedItems[index] = !selectedItems[index];
    emit(HomeIndexState());
  }
}