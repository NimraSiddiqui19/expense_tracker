import 'dart:math';

import 'package:expense_tracker/model/expense_model.dart';
import 'package:expense_tracker/utils/app_assets.dart';

import 'package:expense_tracker/utils/app_colors.dart';

List<ExpenseModel> listOfExpenses = <ExpenseModel>[
  ExpenseModel(
    expenseID: Random().nextInt(1000000),
    name: "Biryani",
    category: ExpenseCategory(
      name: "Food",
      icon: AppAssets.foodIcon,
      color: AppColors.colorFFF1D6,
    ),
    createdAt: DateTime.now(),
    expValue: 10,
  ),
  ExpenseModel(
    expenseID: Random().nextInt(1000000),

    name: "KE bill",
    category: ExpenseCategory(
      name: "Bills",
      icon: AppAssets.billIcon,
      color: AppColors.colorEADFFD,
    ),
    createdAt: DateTime.now(),
    expValue: 10,
  ),
  ExpenseModel(
    expenseID: Random().nextInt(1000000),

    name: "Car Fuel",
    category: ExpenseCategory(
      name: "Transport",
      icon: AppAssets.transportIcon,
      color: AppColors.colorDCEBFF,
    ),
    createdAt: DateTime.now(),
    expValue: 10,
  ),
  ExpenseModel(
    expenseID: Random().nextInt(1000000),

    name: "CBC blood test",
    category: ExpenseCategory(
      name: "Health",
      icon: AppAssets.healthIcon,
      color: AppColors.colorFDE1DE,
    ),
    createdAt: DateTime.now(),
    expValue: 10,
  ),
];
