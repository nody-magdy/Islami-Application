
import 'package:flutter/cupertino.dart';
import 'package:islami_application/feature/tabs/quran_tab/most_recent_list.dart';
import 'package:islami_application/model/sura_model.dart';
class SuraDetalisAgurments {
  SuraModel suras;
  GlobalKey<MostRecentListState> mostRecent;

  SuraDetalisAgurments({required this.suras,required this.mostRecent });
}