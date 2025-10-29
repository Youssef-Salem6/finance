import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:finance/constant/colors.dart';
import 'package:finance/cubit/addCubit/add_data_cubit.dart';
import 'package:finance/cubit/fetchCubit/fetch_data_cubit.dart';
import 'package:finance/model/financeModel.dart';
import 'package:finance/tools/CustomButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

// ignore: must_be_immutable
class AddAmount extends StatefulWidget {
  AddAmount({
    super.key,
    required this.isPlus,
    this.financeModel,
  });
  FinanceModel? financeModel;
  final bool isPlus;

  @override
  State<AddAmount> createState() => _AddAmountState();
}

class _AddAmountState extends State<AddAmount> {
  String num = "";
  TextEditingController titleController = TextEditingController();
  @override
  void initState() {
    super.initState();
    if (widget.financeModel != null) {
      num = widget.financeModel!.value > 0
          ? widget.financeModel!.value.toString()
          : (widget.financeModel!.value * -1).toString();
      titleController.text = widget.financeModel!.title;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: AnimatedTextKit(
          repeatForever: false,
          animatedTexts: [
            TypewriterAnimatedText(widget.isPlus ? "Plus" : "Minus",
                textStyle: const TextStyle(fontSize: 22))
          ],
        ),
      ),
      body: BlocProvider(
        create: (context) => AddDataCubit(),
        child: BlocBuilder<AddDataCubit, AddDataState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    controller: titleController,
                    style: TextStyle(color: kDark),
                    decoration: InputDecoration(
                        hintText: "Note...",
                        hintStyle: TextStyle(color: kDark),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 25, vertical: 25),
                        border: InputBorder.none,
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(12)),
                        enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(12)),
                        errorBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(12)),
                        disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(12)),
                        fillColor: kSecPurble,
                        filled: true),
                  ),
                  const Gap(20),
                  Container(
                    height: 75,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: widget.isPlus ? kSecGreen : kSecRed,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.isPlus ? "+ " : "- ",
                          style: TextStyle(fontSize: 20, color: kDark),
                        ),
                        Text(
                          num == "" ? "0.0" : num,
                          style: TextStyle(fontSize: 20, color: kDark),
                        ),
                      ],
                    ),
                  ),
                  const Gap(50),
                  Row(
                    children: [
                      Expanded(
                          child: NumCard(
                              num: "7",
                              onTap: () {
                                setState(() {
                                  // ignore: prefer_interpolation_to_compose_strings
                                  num = num + "7";
                                });
                              })),
                      const Gap(10),
                      Expanded(
                          child: NumCard(
                              num: "8",
                              onTap: () {
                                setState(() {
                                  // ignore: prefer_interpolation_to_compose_strings
                                  num = num + "8";
                                });
                              })),
                      const Gap(10),
                      Expanded(
                          child: NumCard(
                              num: "9",
                              onTap: () {
                                setState(() {
                                  // ignore: prefer_interpolation_to_compose_strings
                                  num = num + "9";
                                });
                              })),
                    ],
                  ),
                  const Gap(10),
                  Row(
                    children: [
                      Expanded(
                          child: NumCard(
                              num: "4",
                              onTap: () {
                                setState(() {
                                  // ignore: prefer_interpolation_to_compose_strings
                                  num = num + "4";
                                });
                              })),
                      const Gap(10),
                      Expanded(
                          child: NumCard(
                              num: "5",
                              onTap: () {
                                setState(() {
                                  // ignore: prefer_interpolation_to_compose_strings
                                  num = num + "5";
                                });
                              })),
                      const Gap(10),
                      Expanded(
                          child: NumCard(
                              num: "6",
                              onTap: () {
                                setState(() {
                                  // ignore: prefer_interpolation_to_compose_strings
                                  num = num + "6";
                                });
                              })),
                    ],
                  ),
                  const Gap(10),
                  Row(
                    children: [
                      Expanded(
                          child: NumCard(
                              num: "1",
                              onTap: () {
                                setState(() {
                                  // ignore: prefer_interpolation_to_compose_strings
                                  num = num + "1";
                                });
                              })),
                      const Gap(10),
                      Expanded(
                          child: NumCard(
                              num: "2",
                              onTap: () {
                                setState(() {
                                  // ignore: prefer_interpolation_to_compose_strings
                                  num = num + "2";
                                });
                              })),
                      const Gap(10),
                      Expanded(
                          child: NumCard(
                              num: "3",
                              onTap: () {
                                setState(() {
                                  // ignore: prefer_interpolation_to_compose_strings
                                  num = num + "3";
                                });
                              })),
                    ],
                  ),
                  const Gap(10),
                  Row(
                    children: [
                      Expanded(
                          child: NumCard(
                              num: ".",
                              onTap: () {
                                setState(() {
                                  if (!num.contains(".")) {
                                    if (num == "") {
                                      num = "0.";
                                    } else {
                                      // ignore: prefer_interpolation_to_compose_strings
                                      num = num + ".";
                                    }
                                  }
                                });
                              })),
                      const Gap(10),
                      Expanded(
                          child: NumCard(
                              num: "0",
                              onTap: () {
                                setState(() {
                                  // ignore: prefer_interpolation_to_compose_strings
                                  num == "0" ? null : num = num + "0";
                                });
                              })),
                      const Gap(10),
                      Expanded(
                          child: GestureDetector(
                        onTap: () {
                          setState(() {
                            num == ""
                                ? null
                                : num = num.substring(0, num.length - 1);
                          });
                        },
                        child: Container(
                          height: 80,
                          decoration: BoxDecoration(
                              color: kDark,
                              borderRadius: BorderRadius.circular(12)),
                          child: Center(
                              child: Icon(
                            Icons.backspace_outlined,
                            size: 30,
                            color: kWhite,
                          )),
                        ),
                      )),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                          child: GestureDetector(
                              onTap: () {
                                try {
                                  if (widget.financeModel != null) {
                                    widget.financeModel!.title =
                                        titleController.text;
                                    widget.financeModel!.value = widget.isPlus
                                        ? double.parse(num)
                                        : double.parse(num) * -1;
                                    widget.financeModel!.save();
                                  } else {
                                    BlocProvider.of<AddDataCubit>(context)
                                        .addData(
                                      FinanceModel(
                                        date: DateTime.now(),
                                        title: titleController.text,
                                        value: widget.isPlus
                                            ? double.parse(num)
                                            : double.parse(num) * -1,
                                      ),
                                    );
                                  }
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(SnackBar(
                                    backgroundColor: Colors.green,
                                    content: Text(
                                      widget.financeModel == null
                                          ? "Added"
                                          : "updated",
                                      style: const TextStyle(fontSize: 18),
                                    ),
                                  ));
                                  BlocProvider.of<FetchDataCubit>(context)
                                      .fetchData();
                                  Navigator.pop(context);

                                  // ignore: unused_catch_clause
                                } on Exception catch (e) {
                                  // TODO
                                }
                              },
                              child: CustomButton(
                                  name: widget.financeModel == null
                                      ? "Done"
                                      : "Update",
                                  color: kSecBlue))),
                      const Gap(20),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            BlocProvider.of<FetchDataCubit>(context)
                                .fetchData();
                            Navigator.pop(context);
                          },
                          child: CustomButton(
                            name: "Cancle",
                            color: kSecRed,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class NumCard extends StatelessWidget {
  NumCard({super.key, required this.num, required this.onTap});
  Function() onTap;
  String num;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 80,
        decoration: BoxDecoration(
            color: kDark, borderRadius: BorderRadius.circular(12)),
        child: Center(
          child: Text(
            num,
            style: TextStyle(color: kWhite, fontSize: 20),
          ),
        ),
      ),
    );
  }
}
