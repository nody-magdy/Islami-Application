import 'package:islami_application/core/text_manager/text_manager.dart';

class RadioModel{
  String name;
  RadioModel({required this.name});
 static List<RadioModel> radio=[
    RadioModel(name: TextManager.radio),
    RadioModel(name: TextManager.reciters),
  ];
}