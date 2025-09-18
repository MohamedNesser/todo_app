
import 'package:easy_date_timeline/easy_date_timeline.dart';

import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../../app_provider/task_provider.dart';

class ListDateTime extends StatelessWidget {
  const ListDateTime({super.key});

  @override
  Widget build(BuildContext context) {
    var listtaskprovider=Provider.of<TaskProvider>(context);
    return    EasyDateTimeLine(
      initialDate:listtaskprovider.selectdate  ,
      onDateChange: (selectedDate) {
         listtaskprovider.changeselectdate(selectedDate);
      },
      headerProps: const EasyHeaderProps(
        monthPickerType: MonthPickerType.switcher,
        dateFormatter: DateFormatter.fullDateDMY(),
      ),
      dayProps: const EasyDayProps(
        dayStructure: DayStructure.dayStrDayNum,
        activeDayStyle: DayStyle(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(8)),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xff3371FF),
                Color(0xff8426D6),
              ],
            ),
          ),
        ),
      ),
    );

  }
}
