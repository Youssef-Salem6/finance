import 'package:finance/constant/colors.dart';
import 'package:finance/cubit/fetchCubit/fetch_data_cubit.dart';
import 'package:finance/model/financeModel.dart';
import 'package:finance/pages/addAmount.dart';
import 'package:finance/pages/seeAll.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<FetchDataCubit>(context).fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
        valueListenable: Hive.box("darkModeBox").listenable(),
        builder: (context, box, child) {
          var darkMode = box.get('darkMode', defaultValue: false);
          return Scaffold(
            extendBody: true,
            appBar: AppBar(
              forceMaterialTransparency: true,
              backgroundColor: kWhite,
              actions: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: GestureDetector(
                    onTap: () {
                      box.put('darkMode', !darkMode);
                    },
                    child: Icon(
                      !darkMode == true ? Icons.dark_mode : Icons.light_mode,
                      size: 28,
                    ),
                  ),
                )
              ],
              title: const Text("Welcome,"),
            ),
            body: BlocBuilder<FetchDataCubit, FetchDataState>(
              builder: (context, state) {
                return Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 5,
                            child: Container(
                              height: 110,
                              decoration: BoxDecoration(
                                color: kDark,
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(8),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Balance",
                                      style: TextStyle(
                                          color: kWhite, fontSize: 22),
                                    ),
                                    const Gap(8),
                                    Text(
                                      NumberFormat.compactCurrency(
                                              symbol: "EGP ", decimalDigits: 2)
                                          .format(
                                              BlocProvider.of<FetchDataCubit>(
                                                      context)
                                                  .sum),
                                      style: TextStyle(
                                          color: kWhite, fontSize: 25),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const Gap(2),
                          Expanded(
                            flex: 1,
                            child: Container(
                              height: 110,
                              decoration: BoxDecoration(
                                color: kSecPurble,
                                borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(8),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Gap(10),
                      Row(
                        children: [
                          Expanded(
                            flex: 5,
                            child: Container(
                              height: 110,
                              decoration: BoxDecoration(
                                color: kDark,
                                borderRadius: const BorderRadius.only(
                                  bottomLeft: Radius.circular(8),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Today ",
                                      style: TextStyle(
                                          color: kWhite, fontSize: 22),
                                    ),
                                    const Gap(8),
                                    Text(
                                      NumberFormat.compactCurrency(
                                              symbol: "EGP ", decimalDigits: 2)
                                          .format(
                                              BlocProvider.of<FetchDataCubit>(
                                                      context)
                                                  .todaySum),
                                      style: TextStyle(
                                          color: kWhite, fontSize: 25),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const Gap(2),
                          Expanded(
                            flex: 1,
                            child: Container(
                              height: 110,
                              decoration: BoxDecoration(
                                  color: kSecRed,
                                  borderRadius: const BorderRadius.only(
                                      bottomRight: Radius.circular(8))),
                            ),
                          ),
                        ],
                      ),
                      const Gap(20),
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AddAmount(
                                      isPlus: true,
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                height: 70,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: kSecGreen),
                                child: Row(
                                  children: [
                                    Lottie.asset(
                                        "assets/images/plus-circle.json",
                                        width: 40,
                                        height: 40),
                                    Text(
                                      "Plus",
                                      style:
                                          TextStyle(fontSize: 18, color: kDark),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const Gap(20),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => AddAmount(
                                              isPlus: false,
                                            )));
                              },
                              child: Container(
                                height: 70,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: kSecRed),
                                child: Row(
                                  children: [
                                    Lottie.asset(
                                        "assets/images/minus-circle.json",
                                        width: 40,
                                        height: 40),
                                    Text(
                                      "Minus",
                                      style:
                                          TextStyle(fontSize: 18, color: kDark),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Gap(30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Activities",
                            style: TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: kSecPurble,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const SeeAll()));
                                },
                                child: Text(
                                  "See All",
                                  style: TextStyle(fontSize: 16, color: kDark),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ListView.builder(
                              itemCount:
                                  BlocProvider.of<FetchDataCubit>(context)
                                      .todayFinanceList
                                      .length,
                              itemBuilder: (context, index) {
                                List<FinanceModel> data =
                                    BlocProvider.of<FetchDataCubit>(context)
                                        .todayFinanceList
                                        .reversed
                                        .toList();
                                return Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Dismissible(
                                    secondaryBackground: Container(
                                        decoration: BoxDecoration(
                                            color: kSecGreen,
                                            borderRadius:
                                                BorderRadius.circular(12)),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            Lottie.asset(
                                                "assets/images/edit.json",
                                                repeat: false,
                                                width: 40,
                                                height: 40),
                                            const Gap(10),
                                          ],
                                        )),
                                    background: Container(
                                      decoration: BoxDecoration(
                                          color: kSecRed,
                                          borderRadius:
                                              BorderRadius.circular(12)),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          const Gap(10),
                                          Lottie.asset(
                                              "assets/images/trash.json",
                                              width: 40,
                                              height: 40,
                                              repeat: false),
                                        ],
                                      ),
                                    ),
                                    onDismissed: (direction) {
                                      if (direction ==
                                          DismissDirection.endToStart) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => AddAmount(
                                              isPlus: data[index].value > 0
                                                  ? true
                                                  : false,
                                              financeModel: data[index],
                                            ),
                                          ),
                                        );
                                      } else if (direction ==
                                          DismissDirection.startToEnd) {
                                        data[index].delete();
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(SnackBar(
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
                                            backgroundColor:
                                                data[index].value > 0
                                                    ? kSecPurble
                                                    : kSecRed,
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  data[index].title,
                                                  style: const TextStyle(
                                                      fontSize: 16),
                                                ),
                                                Text(
                                                  DateFormat.yMMMEd()
                                                      .format(data[index].date)
                                                      .toString(),
                                                  style: const TextStyle(
                                                      fontSize: 16),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const Spacer(),
                                          Text(
                                            "${data[index].value}",
                                            style:
                                                const TextStyle(fontSize: 16),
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
              },
            ),
          );
        });
  }
}
