import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() =>
      _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  int selectedTab = 0; // 0 = Expense, 1 = Income
  String? selectedCategory;
  DateTime selectedDate = DateTime.now();
  TextEditingController amountController = TextEditingController();

  final List<String> expenseCategories = [
    "Food",
    "Shopping",
    "Entertainment",
    "Housing",
    "Transportation",
    "Utilities",
    "Healthcare",
    "Other"
  ];

  final List<String> incomeCategories = [
    "Salary",
    "Bonus",
    "Investment",
    "Allowance",
    "Savings",
    "Other"
  ];

  @override
  Widget build(BuildContext context) {
    List<String> currentCategories =
        selectedTab == 0 ? expenseCategories : incomeCategories;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),

        appBar: AppBar(
          backgroundColor: const Color(0xFFF1DADA),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            "New Transaction",
            style: TextStyle(color: Colors.black),
          ),
          centerTitle: true,
        ),

        body: Column(
          children: [

            // Tabs
            Container(
              color: const Color(0xFFF1DADA),
              child: TabBar(
                onTap: (index) {
                  setState(() {
                    selectedTab = index;
                    selectedCategory = null;
                  });
                },
                indicatorColor: Colors.black,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.grey,
                tabs: const [
                  Tab(text: "Expense"),
                  Tab(text: "Income"),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                      const Text("Amount"),
                      const SizedBox(height: 10),

                      Row(
                        children: [
                          const Text(
                            "₱",
                            style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: amountController,
                              keyboardType:
                                  TextInputType.number,
                              style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight:
                                      FontWeight.bold),
                              decoration:
                                  const InputDecoration(
                                hintText: "0",
                                border:
                                    UnderlineInputBorder(),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      const Text("Category"),
                      const SizedBox(height: 10),

                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: currentCategories
                            .map(
                              (category) =>
                                  ChoiceChip(
                                label:
                                    Text(category),
                                selected:
                                    selectedCategory ==
                                        category,
                                onSelected:
                                    (selected) {
                                  setState(() {
                                    selectedCategory =
                                        category;
                                  });
                                },
                              ),
                            )
                            .toList(),
                      ),

                      const SizedBox(height: 25),

                      const Text("Date"),
                      const SizedBox(height: 10),

                      GestureDetector(
                        onTap: () async {
                          DateTime? picked =
                              await showDatePicker(
                            context: context,
                            initialDate:
                                selectedDate,
                            firstDate:
                                DateTime(2000),
                            lastDate:
                                DateTime(2100),
                          );

                          if (picked != null) {
                            setState(() {
                              selectedDate = picked;
                            });
                          }
                        },
                        child: Container(
                          padding:
                              const EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 12),
                          decoration:
                              BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(
                                    8),
                            border: Border.all(
                                color: Colors.grey),
                            color: Colors.white,
                          ),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment
                                    .spaceBetween,
                            children: [
                              Text(
                                DateFormat(
                                        'dd/MM/yyyy')
                                    .format(
                                        selectedDate),
                              ),
                              const Icon(
                                  Icons
                                      .calendar_today),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),

                      SizedBox(
                        width: double.infinity,
                        child:
                            ElevatedButton(
                          style:
                              ElevatedButton
                                  .styleFrom(
                            backgroundColor:
                                Colors.grey,
                            padding:
                                const EdgeInsets
                                    .all(15),
                          ),
                          onPressed: () {
                            // For now just print
                            print(
                                "Saved: ${amountController.text}");
                          },
                          child: Text(
                            selectedTab == 0
                                ? "Save Expense"
                                : "Save Income",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}