
import 'package:islami_application/core/constant_manager/constant_manager.dart';
import 'package:islami_application/model/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager{
 static Future <void> saveSouraIndex(int suraIndex)async{
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex =  sharedPrefs.getStringList(CashConstant.mostRecentSurasKey)??[];

    if(mostRecentSurasIndex.contains(suraIndex.toString())){
      mostRecentSurasIndex.remove(suraIndex.toString());
    }
    if(mostRecentSurasIndex.length >6) {
      mostRecentSurasIndex.remove(mostRecentSurasIndex.first);
    }
    mostRecentSurasIndex.add(suraIndex.toString());
    sharedPrefs.setStringList(CashConstant.mostRecentSurasKey,mostRecentSurasIndex);
  }
 static Future<List <SuraModel>>getMostRecentSuras()async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex = sharedPrefs.getStringList(
        CashConstant.mostRecentSurasKey) ?? [];
    List<SuraModel> mostRecentSuras = [];
    for (int i = 0; i < mostRecentSurasIndex.length-1; i++) {
      int index = int.parse(mostRecentSurasIndex[i]);
      mostRecentSuras.add(SuraModel.suras[index]);
    }
    return mostRecentSuras.reversed.toList();
  }
}