
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_application/core/colors_manager/colors_Manager.dart';
import 'package:islami_application/core/image_manager/image_manager.dart';
import 'package:islami_application/model/sura_detalis_agurments.dart';
class SuraDetailsScreen extends StatefulWidget {
   const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses =[];
  late SuraDetalisAgurments arguments;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    arguments = ModalRoute.of(context)!.settings.arguments as SuraDetalisAgurments;

    LoadSuraContent(arguments.suras.suraIndex);
  }
  @override
  void dispose() {
    arguments.mostRecent.currentState?.fetchmostRecentsuras();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
  // if(verses.isEmpty)LoadSuraContent(arguments.suras.suraIndex);
    return Scaffold(
      appBar: AppBar(
        title: Text(arguments.suras.suraNameEn),
      ),
      body: Padding(
        padding:  REdgeInsets.all(16),
        child: Column(
          children: [
            Stack(
              children: [
                Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Image.asset(ImageManager.leftcorner),
                   Text(arguments.suras.suraNameAr,style: TextTheme.of(context).bodyLarge),
                   Image.asset(ImageManager.rightcorner),
                 ],
                ),
        ]
            ),
            Expanded(
                child:
                    verses.isEmpty?Center(
                      child: CircularProgressIndicator(color: ColorsManager.gold,),
                    )
                :ListView.builder(itemBuilder:(context,index)=>
                        Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.symmetric(vertical: 10,horizontal: 8),
                          margin: EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all( color: ColorsManager.gold)


                          ),
                            child: Text(verses[index],textDirection : TextDirection.rtl,style:TextTheme.of(context).titleMedium,))
                      ,itemCount: verses.length,
                    ),
            ),
          ],
        ),
      ),
    );
  }
  void LoadSuraContent(int index)async{
    String filepath ="assets/file/Suras/${index +1}.txt";
    String fileContent = await rootBundle.loadString(filepath);
    List<String> suraLines =fileContent.trim().split("\n");
    for(int i=0; i<suraLines.length;i++){
      suraLines[i] += "[${i+1}]";
    }
    verses = suraLines;
    await Future.delayed(Duration(seconds: 1));
    setState(() {
    });

  }
}
