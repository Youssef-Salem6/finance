import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:finance/constant/colors.dart';
import 'package:finance/cubit/fetchCubit/fetch_data_cubit.dart';
import 'package:finance/model/financeModel.dart';
import 'package:finance/pages/addAmount.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:table_calendar/table_calendar.dart';

class SeeAll extends StatefulWidget {
  const SeeAll({super.key});

  @override
  State<SeeAll> createState() => _SeeAllState();
}

class _SeeAllState extends State<SeeAll> {
  CalendarFormat myformat = CalendarFormat.week;
  DateTime currentFocusedDay = DateTime.now();
  DateTime mySelectedDay = DateTime.now();

  @override
  void initState() {
    super.initState();
    BlocProvider.of<FetchDataCubit>(context)
        .fetchDataByDate(dateTime: mySelectedDay);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: AnimatedTextKit(
            repeatForever: false,
            animatedTexts: [TypewriterAnimatedText("All Activities")]),
      ),
      body: Column(
        children: [
          TableCalendar(
            formatAnimationCurve: Curves.bounceInOut,
            firstDay: DateTime.utc(2023, 12, 12),
            lastDay: DateTime.now(),
            focusedDay: currentFocusedDay,
            currentDay: mySelectedDay,
            calendarFormat: myformat,
            onFormatChanged: (format) {
              setState(() {
                myformat = format;
              });
            },
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                currentFocusedDay = focusedDay;
                mySelectedDay = selectedDay;
                BlocProvider.of<FetchDataCubit>(context).selectedDate =
                    selectedDay;
              });
              BlocProvider.of<FetchDataCubit>(context).fetchData();
              BlocProvider.of<FetchDataCubit>(context).fetchDataByDate(
                  dateTime:
                      BlocProvider.of<FetchDataCubit>(context).selectedDate);
            },
          ),
          const Gap(20),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                  itemCount: BlocProvider.of<FetchDataCubit>(context)
                      .dateFinanceList
                      .length,
                  itemBuilder: (context, index) {
                    List<FinanceModel> data =
                        BlocProvider.of<FetchDataCubit>(context)
                            .dateFinanceList
                            .reversed
                            .toList();
                    return Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Dismissible(
                        secondaryBackground: Container(
                            decoration: BoxDecoration(
                                color: kSecGreen,
                                borderRadius: BorderRadius.circular(12)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Lottie.asset("assets/images/edit.json",
                                    repeat: false, width: 40, height: 40),
                                const Gap(10),
                              ],
                            )),
                        background: Container(
                          decoration: BoxDecoration(
                              color: kSecRed,
                              borderRadius: BorderRadius.circular(12)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const Gap(10),
                              Lottie.asset("assets/images/trash.json",
                                  width: 40, height: 40, repeat: false),
                            ],
                          ),
                        ),
                        onDismissed: (direction) {
                          if (direction == DismissDirection.endToStart) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AddAmount(
                                  isPlus: data[index].value > 0 ? true : false,
                                  financeModel: data[index],
                                ),
                              ),
                            );
                          } else if (direction == DismissDirection.startToEnd) {
                            data[index].delete();
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              backgroundColor: kMainRed,
                              content: const Text(
                                "Deleted",
                                style: TextStyle(fontSize: 18),
                              ),
                            ));
                            BlocProvider.of<FetchDataCubit>(context)
                                .fetchData();
                          }
                        },
                        key: UniqueKey(),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 22,
                                backgroundColor: data[index].value > 0
                                    ? kSecPurble
                                    : kSecRed,
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      data[index].title,
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                    Text(
                                      DateFormat.yMMMEd()
                                          .format(data[index].date)
                                          .toString(),
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              Text(
                                "${data[index].value}",
                                style: const TextStyle(fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
            ),
          )
        ],
      ),
    );
  }
}
