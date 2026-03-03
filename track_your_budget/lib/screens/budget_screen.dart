import 'package:flutter/material.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  List<Map<String, dynamic>> budgets = [];

  void _openAddBudget() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddBudgetPage(),
      ),
    );

    if (result != null) {
      setState(() {
        budgets.add(result);
      });
    }
  }

  void _deleteBudget(int index) {
    setState(() {
      budgets.removeAt(index);
    });
  }

  void _editBudget(int index) async {
    final updatedBudget = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddBudgetPage(
          isEditing: true,
          existingBudget: budgets[index],
        ),
      ),
    );

    if (updatedBudget != null) {
      setState(() {
        budgets[index] = updatedBudget;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),

        appBar: AppBar(
          backgroundColor: const Color(0xFFF1DADA),
          title: const Text(
            "My Wallet",
            style: TextStyle(color: Colors.black),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.add, color: Colors.black),
              onPressed: _openAddBudget,
            )
          ],
        ),

        body: budgets.isEmpty
            ? Center(
                child: ElevatedButton(
                  onPressed: _openAddBudget,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 15),
                  ),
                  child: const Text("Create New Budget"),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(15),
                itemCount: budgets.length,
                itemBuilder: (context, index) {
                  final budget = budgets[index];

                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    margin: const EdgeInsets.only(bottom: 15),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [

                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                budget['name'],
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              PopupMenuButton(
                                itemBuilder: (context) => const [
                                  PopupMenuItem(
                                    value: 'edit',
                                    child: Text("Edit"),
                                  ),
                                  PopupMenuItem(
                                    value: 'delete',
                                    child: Text("Delete"),
                                  ),
                                ],
                                onSelected: (value) {
                                  if (value == 'delete') {
                                    _deleteBudget(index);
                                  } else if (value ==
                                      'edit') {
                                    _editBudget(index);
                                  }
                                },
                              )
                            ],
                          ),

                          const SizedBox(height: 10),

                          LinearProgressIndicator(
                            value: 0.0,
                            minHeight: 12,
                            backgroundColor:
                                Colors.grey[300],
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "₱0.00 / ₱${budget['amount']}",
                            style: const TextStyle(
                              color: Colors.green,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            "₱${budget['amount']} Left",
                            style: const TextStyle(
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}








// ====================== ADD / EDIT BUDGET PAGE ======================

class AddBudgetPage extends StatefulWidget {
  final bool isEditing;
  final Map<String, dynamic>? existingBudget;

  const AddBudgetPage({
    super.key,
    this.isEditing = false,
    this.existingBudget,
  });

  @override
  State<AddBudgetPage> createState() =>
      _AddBudgetPageState();
}

class _AddBudgetPageState
    extends State<AddBudgetPage> {
  final TextEditingController nameController =
      TextEditingController();
  final TextEditingController amountController =
      TextEditingController();

  String selectedType = "Expense";
  String selectedCategory = "All Expense";
  String selectedPeriod = "This Month";

  final List<String> expenseCategories = [
    "All Expense",
    "Food",
    "Shopping",
    "Entertainment",
    "Housing",
    "Transportation",
    "Utilities",
    "Healthcare",
    "Other",
  ];

  final List<String> incomeCategories = [
    "All Income",
    "Salary",
    "Investment",
    "Bonus",
    "Allowance",
    "Savings",
    "Other",
  ];

  final List<String> periods = [
    "This Week",
    "This Month",
    "This Year",
  ];

  @override
  void initState() {
    super.initState();

    if (widget.isEditing &&
        widget.existingBudget != null) {
      nameController.text =
          widget.existingBudget!['name'];
      amountController.text =
          widget.existingBudget!['amount'];
      selectedType =
          widget.existingBudget!['type'];
      selectedCategory =
          widget.existingBudget!['category'];
      selectedPeriod =
          widget.existingBudget!['period'];
    }
  }

  void _saveBudget() {
    Navigator.pop(context, {
      "name": nameController.text,
      "amount": amountController.text,
      "type": selectedType,
      "category": selectedCategory,
      "period": selectedPeriod,
    });
  }

  @override
  Widget build(BuildContext context) {

    List<String> currentCategories =
        selectedType == "Expense"
            ? expenseCategories
            : incomeCategories;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF1DADA),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,
              color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.isEditing
              ? "Edit Budget"
              : "Add Budget",
          style:
              const TextStyle(color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.check,
                color: Colors.black),
            onPressed: _saveBudget,
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

              const Text("Budget Name"),
              TextField(controller: nameController),

              const SizedBox(height: 15),

              const Text("Amount"),
              TextField(
                controller: amountController,
                keyboardType:
                    TextInputType.number,
              ),

              const SizedBox(height: 20),

              const Text("Budget Type"),
              Row(
                children: [
                  ChoiceChip(
                    label:
                        const Text("Expense"),
                    selected:
                        selectedType ==
                            "Expense",
                    onSelected: (_) {
                      setState(() {
                        selectedType =
                            "Expense";
                        selectedCategory =
                            "All Expense";
                      });
                    },
                  ),
                  const SizedBox(width: 10),
                  ChoiceChip(
                    label:
                        const Text("Income"),
                    selected:
                        selectedType ==
                            "Income",
                    onSelected: (_) {
                      setState(() {
                        selectedType =
                            "Income";
                        selectedCategory =
                            "All Income";
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              const Text("Budget For"),
              DropdownButton<String>(
                value: selectedCategory,
                isExpanded: true,
                items: currentCategories
                    .map(
                      (e) =>
                          DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCategory =
                        value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              const Text("Budget Period"),
              DropdownButton<String>(
                value: selectedPeriod,
                isExpanded: true,
                items: periods
                    .map(
                      (e) =>
                          DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedPeriod =
                        value!;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}