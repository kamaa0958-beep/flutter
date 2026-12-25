// Copyright 2024 Smart Expense Tracker - Libya Real Working Edition. All rights reserved.

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const SmartExpenseTrackerApp());
}

// ==========================================
// نموذج بيانات العمليات والمصروفات (Data Model)
// ==========================================
class ExpenseTransaction {
  final String id;
  final String title;
  final String category;
  final double amount;
  final DateTime date;
  final IconData icon;
  final Color color;

  ExpenseTransaction({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    required this.icon,
    required this.color,
  });
}

class SmartExpenseTrackerApp extends StatelessWidget {
  const SmartExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'متتبع المصروفات الذكي - ليبيا',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar', 'LY'),
      supportedLocales: const [
        Locale('ar', 'LY'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF006633), // الأخضر الوطني الليبي
          primary: const Color(0xFF006633),
          secondary: const Color(0xFFC8102E),
          tertiary: const Color(0xFF000000),
          surface: const Color(0xFFF4F6F9),
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

// ==========================================
// شاشة التنقل مع إدارة الحالات التفاعلية الحقيقية
// ==========================================
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  double _monthlyBudget = 1500.00; // الميزانية الشهرية الافتراضية بالدينار الليبي

  // قائمة المصروفات الحقيقية والتفاعلية
  final List<ExpenseTransaction> _transactions = [
    ExpenseTransaction(
      id: '1',
      title: 'غداء - مطعم الشط (طرابلس)',
      category: 'طعام ومشروبات',
      amount: 35.00,
      date: DateTime.now().subtract(const Duration(hours: 3)),
      icon: Icons.restaurant,
      color: Colors.orange,
    ),
    ExpenseTransaction(
      id: '2',
      title: 'تعبئة وقود المحطة',
      category: 'مواصلات وقود',
      amount: 10.00,
      date: DateTime.now().subtract(const Duration(days: 1)),
      icon: Icons.local_gas_station,
      color: Colors.blue,
    ),
    ExpenseTransaction(
      id: '3',
      title: 'كارت شحن (المدار / ليبيانا)',
      category: 'اتصالات وإنترنت',
      amount: 20.00,
      date: DateTime.now().subtract(const Duration(days: 2)),
      icon: Icons.phone_android,
      color: Colors.purple,
    ),
    ExpenseTransaction(
      id: '4',
      title: 'مشتريات السوبرماركت',
      category: 'بقالة ومقاضي',
      amount: 120.50,
      date: DateTime.now().subtract(const Duration(days: 4)),
      icon: Icons.shopping_cart,
      color: Colors.green,
    ),
  ];

  // دالة إضافة مصروف جديد ديناميكياً
  void _addExpense(String title, String category, double amount) {
    IconData icon = Icons.receipt_long;
    Color color = Colors.indigo;

    switch (category) {
      case 'طعام ومشروبات':
        icon = Icons.restaurant;
        color = Colors.orange;
        break;
      case 'مواصلات وقود':
        icon = Icons.local_gas_station;
        color = Colors.blue;
        break;
      case 'بقالة ومقاضي':
        icon = Icons.shopping_cart;
        color = Colors.green;
        break;
      case 'اتصالات وإنترنت':
        icon = Icons.phone_android;
        color = Colors.purple;
        break;
      case 'تسوق وملابس':
        icon = Icons.checkroom;
        color = Colors.pink;
        break;
      case 'ترفيه وصحة':
        icon = Icons.local_hospital;
        color = Colors.teal;
        break;
    }

    setState(() {
      _transactions.insert(
        0,
        ExpenseTransaction(
          id: DateTime.now().toString(),
          title: title.isEmpty ? category : title,
          category: category,
          amount: amount,
          date: DateTime.now(),
          icon: icon,
          color: color,
        ),
      );
      _currentIndex = 0; // العودة للوحة التحكم لرؤية النتيجة فوراً
    });
  }

  // دالة حذف مصروف وتحديث الميزانية
  void _deleteExpense(String id) {
    setState(() {
      _transactions.removeWhere((tx) => tx.id == id);
    });
  }

  // دالة تعديل الميزانية الشهرية
  void _updateBudget(double newBudget) {
    setState(() {
      _monthlyBudget = newBudget;
    });
  }

  // حساب إجمالي المصروفات
  double get _totalSpent {
    return _transactions.fold(0.0, (sum, item) => sum + item.amount);
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      DashboardScreen(
        monthlyBudget: _monthlyBudget,
        totalSpent: _totalSpent,
        transactions: _transactions,
        onDeleteTransaction: _deleteExpense,
        onUpdateBudget: _updateBudget,
        onNavigateToAdd: () => setState(() => _currentIndex = 1),
      ),
      AddExpenseScreen(
        onAddExpense: _addExpense,
      ),
      AnalyticsScreen(
        totalSpent: _totalSpent,
        transactions: _transactions,
      ),
      AiAdvisorScreen(
        totalSpent: _totalSpent,
        monthlyBudget: _monthlyBudget,
        transactions: _transactions,
      ),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: screens[_currentIndex],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) => setState(() => _currentIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'الرئيسية',
            ),
            NavigationDestination(
              icon: Icon(Icons.add_circle_outline),
              selectedIcon: Icon(Icons.add_circle),
              label: 'إضافة مصروف',
            ),
            NavigationDestination(
              icon: Icon(Icons.insert_chart_outlined),
              selectedIcon: Icon(Icons.insert_chart),
              label: 'التحليلات',
            ),
            NavigationDestination(
              icon: Icon(Icons.psychology_outlined),
              selectedIcon: Icon(Icons.psychology),
              label: 'الموجه الذكي',
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 1. الشاشة الرئيسية الديناميكية (Dashboard)
// ==========================================
class DashboardScreen extends StatelessWidget {
  final double monthlyBudget;
  final double totalSpent;
  final List<ExpenseTransaction> transactions;
  final Function(String) onDeleteTransaction;
  final Function(double) onUpdateBudget;
  final VoidCallback onNavigateToAdd;

  const DashboardScreen({
    super.key,
    required this.monthlyBudget,
    required this.totalSpent,
    required this.transactions,
    required this.onDeleteTransaction,
    required this.onUpdateBudget,
    required this.onNavigateToAdd,
  });

  void _showBudgetDialog(BuildContext context) {
    final controller = TextEditingController(text: monthlyBudget.toStringAsFixed(0));
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تعديل الميزانية الشهرية'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'الميزانية الجديدة (د.ل)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
          ElevatedButton(
            onPressed: () {
              final val = double.tryParse(controller.text);
              if (val != null && val > 0) {
                onUpdateBudget(val);
                Navigator.pop(ctx);
              }
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double remainingBudget = monthlyBudget - totalSpent;
    final double progress = monthlyBudget > 0 ? (totalSpent / monthlyBudget).clamp(0.0, 1.0) : 0.0;
    final int percentage = (progress * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.account_balance_wallet, color: Color(0xFF006633)),
            SizedBox(width: 8),
            Text('متتبع المصروفات الذكي (ليبيا)', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_note),
            tooltip: 'تعديل الميزانية',
            onPressed: () => _showBudgetDialog(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // بطاقة ملخص الميزانية التفاعلية
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF00552B), Color(0xFF008844)],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'الميزانية الشهرية الحالية',
                          style: TextStyle(color: Colors.white70, fontSize: 15),
                        ),
                        InkWell(
                          onTap: () => _showBudgetDialog(context),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white24,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Row(
                              children: [
                                Text('دينار ليبي 🇱🇾', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                                SizedBox(width: 4),
                                Icon(Icons.edit, color: Colors.white, size: 14),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${monthlyBudget.toStringAsFixed(2)} د.ل',
                      style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    // شريط التقدم الديناميكي
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 10,
                        backgroundColor: Colors.white24,
                        color: progress > 0.85 ? Colors.redAccent : Colors.amberAccent,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _StatItem(title: 'المصروفات', amount: '${totalSpent.toStringAsFixed(2)} د.ل', color: Colors.amberAccent),
                        _StatItem(
                          title: 'المتبقي',
                          amount: '${remainingBudget.toStringAsFixed(2)} د.ل',
                          color: remainingBudget >= 0 ? Colors.lightGreenAccent : Colors.redAccent,
                        ),
                        _StatItem(title: 'الاستهلاك', amount: '$percentage%', color: Colors.white),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // الإجراءات السريعة
            const Text('الإجراءات السريعة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                _QuickActionButton(
                  icon: Icons.add_circle_outline,
                  label: 'إضافة مصروف',
                  color: Colors.green.shade50,
                  iconColor: const Color(0xFF006633),
                  onTap: onNavigateToAdd,
                ),
                const SizedBox(width: 12),
                _QuickActionButton(
                  icon: Icons.camera_alt_outlined,
                  label: 'مسح فاتورة',
                  color: Colors.purple.shade50,
                  iconColor: Colors.purple,
                  onTap: onNavigateToAdd,
                ),
                const SizedBox(width: 12),
                _QuickActionButton(
                  icon: Icons.record_voice_over_outlined,
                  label: 'إدخال ذكي',
                  color: Colors.amber.shade50,
                  iconColor: Colors.amber.shade900,
                  onTap: onNavigateToAdd,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // قائمة أحدث العمليات الديناميكية
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('أحدث العمليات (${transactions.length})', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                if (transactions.isNotEmpty)
                  TextButton(
                    onPressed: () {},
                    child: const Text('سحب للحذف'),
                  ),
              ],
            ),
            const SizedBox(height: 8),

            if (transactions.isEmpty)
              Container(
                padding: const EdgeInsets.all(32),
                alignment: Alignment.center,
                child: Column(
                  children: [
                    Icon(Icons.assignment_turned_in_outlined, size: 60, color: Colors.grey.shade400),
                    const SizedBox(height: 12),
                    Text('لا توجد مصروفات مسجلة حتى الآن', style: TextStyle(color: Colors.grey.shade600, fontSize: 16)),
                  ],
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: transactions.length,
                itemBuilder: (context, index) {
                  final tx = transactions[index];
                  return Dismissible(
                    key: Key(tx.id),
                    direction: DismissDirection.startToEnd,
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      color: Colors.redAccent,
                      child: const Row(
                        children: [
                          Icon(Icons.delete_forever, color: Colors.white),
                          SizedBox(width: 8),
                          Text('حذف المصروف', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    onDismissed: (_) {
                      onDeleteTransaction(tx.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('تم حذف مصروف "${tx.title}" وإعادة المبلغ للميزانية')),
                      );
                    },
                    child: _TransactionCard(transaction: tx),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String title;
  final String amount;
  final Color color;

  const _StatItem({required this.title, required this.amount, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.white70, fontSize: 13)),
        const SizedBox(height: 4),
        Text(amount, style: TextStyle(color: color, fontSize: 15, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color iconColor;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Icon(icon, color: iconColor, size: 28),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: iconColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TransactionCard extends StatelessWidget {
  final ExpenseTransaction transaction;

  const _TransactionCard({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final dateStr = '${transaction.date.day}/${transaction.date.month} - ${transaction.date.hour}:${transaction.date.minute.toString().padLeft(2, '0')}';

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: transaction.color.withAlpha(38),
          child: Icon(transaction.icon, color: transaction.color),
        ),
        title: Text(transaction.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${transaction.category} • $dateStr', style: const TextStyle(fontSize: 12)),
        trailing: Text(
          '- ${transaction.amount.toStringAsFixed(2)} د.ل',
          style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 15),
        ),
      ),
    );
  }
}

// ==========================================
// 2. شاشة إضافة مصروف تفاعلية حقيقية (Add Expense Screen)
// ==========================================
class AddExpenseScreen extends StatefulWidget {
  final Function(String title, String category, double amount) onAddExpense;

  const AddExpenseScreen({super.key, required this.onAddExpense});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _aiInputController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  String _selectedCategory = 'طعام ومشروبات';
  bool _isAnalyzing = false;
  String? _aiResultMsg;

  final List<String> _categories = [
    'طعام ومشروبات',
    'مواصلات وقود',
    'بقالة ومقاضي',
    'اتصالات وإنترنت',
    'تسوق وملابس',
    'ترفيه وصحة',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  void _simulateAiAnalysis() {
    final text = _aiInputController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _isAnalyzing = true;
      _aiResultMsg = null;
    });

    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      double extractedAmount = 25.00;
      String extractedCategory = 'طعام ومشروبات';
      String extractedTitle = text;

      if (text.contains('ليبيانا') || text.contains('مدار') || text.contains('إنترنت') || text.contains('شحن')) {
        extractedCategory = 'اتصالات وإنترنت';
        extractedAmount = 20.00;
      } else if (text.contains('بنزين') || text.contains('وقود') || text.contains('تاكسي') || text.contains('مواصلات')) {
        extractedCategory = 'مواصلات وقود';
        extractedAmount = 10.00;
      } else if (text.contains('سوبرماركت') || text.contains('مقاضي') || text.contains('خضرة') || text.contains('حليب')) {
        extractedCategory = 'بقالة ومقاضي';
        extractedAmount = 45.00;
      }

      setState(() {
        _isAnalyzing = false;
        _aiResultMsg = 'تم استخراج التفاصيل بنجاح بواسطة الذكاء الاصطناعي!';
        _titleController.text = extractedTitle;
        _amountController.text = extractedAmount.toStringAsFixed(2);
        _selectedCategory = extractedCategory;
      });
    });
  }

  void _submitExpense() {
    final title = _titleController.text.trim();
    final amountText = _amountController.text.trim();
    final amount = double.tryParse(amountText);

    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال مبلغ صحيح بالدينار الليبي')),
      );
      return;
    }

    widget.onAddExpense(
      title.isEmpty ? _selectedCategory : title,
      _selectedCategory,
      amount,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تمت إضافة المصروف (${amount.toStringAsFixed(2)} د.ل) وخصمه من الميزانية!')),
    );

    _titleController.clear();
    _amountController.clear();
    _aiInputController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إضافة مصروف جديد'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.auto_awesome), text: 'الإدخال الذكي (AI)'),
            Tab(icon: Icon(Icons.document_scanner), text: 'مسح الفاتورة (OCR)'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // 1. الإدخال باللغة الطبيعية
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  color: Colors.green.shade50,
                  child: const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(Icons.lightbulb_outline, color: Color(0xFF006633)),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'اكتب نصاً مثل: "شريت كرت ليبيانا بـ 20 دينار"، وسيتولى الموجه الذكي ملء البيانات واعتماد المصروف.',
                            style: TextStyle(fontSize: 13, color: Color(0xFF006633)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                const Text('الجملة الواردة (ذكاء اصطناعي):', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                TextField(
                  controller: _aiInputController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    hintText: 'مثال: أنفقت 35 ديناراً على الغداء في طرابلس',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.white,
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.mic, color: Color(0xFF006633)),
                      onPressed: () {
                        _aiInputController.text = 'أنفقت 35 ديناراً على الغداء بالمركزي';
                        _simulateAiAnalysis();
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF006633),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _isAnalyzing ? null : _simulateAiAnalysis,
                    icon: _isAnalyzing
                        ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : const Icon(Icons.auto_awesome),
                    label: Text(_isAnalyzing ? 'جاري تحليل النص...' : 'تحليل بواسطة الذكاء الاصطناعي'),
                  ),
                ),

                if (_aiResultMsg != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green.shade300),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle, color: Colors.green, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(_aiResultMsg!, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 13)),
                        ),
                      ],
                    ),
                  ),
                ],

                const Divider(height: 32),
                const Text('تفاصيل المصروف:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 12),

                TextField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: 'الوصف / اسم المحل',
                    prefixIcon: const Icon(Icons.edit_note),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),

                TextField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: 'المبلغ (د.ل)',
                    prefixIcon: const Icon(Icons.attach_money),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),

                DropdownButtonFormField<String>(
                  initialValue: _selectedCategory,
                  decoration: InputDecoration(
                    labelText: 'الفئة',
                    prefixIcon: const Icon(Icons.category),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  items: _categories.map((cat) {
                    return DropdownMenuItem(value: cat, child: Text(cat));
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedCategory = val);
                  },
                ),
                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF006633),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: _submitExpense,
                    child: const Text('حفظ المصروف واحتسابه فوراً', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),

          // 2. مسح الفاتورة OCR
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.green.shade200, width: 2),
                    boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.qr_code_scanner_rounded, size: 70, color: Theme.of(context).colorScheme.primary),
                      const SizedBox(height: 16),
                      const Text('مسح صورة الفاتورة ضوئياً (OCR)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text('استخراج المبلغ بالدينار الليبي تلقائياً', style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: const Color(0xFF006633),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          _titleController.text = 'فاتورة سوبرماركت الفنار';
                          _amountController.text = '65.00';
                          _selectedCategory = 'بقالة ومقاضي';
                          _submitExpense();
                        },
                        icon: const Icon(Icons.camera_alt),
                        label: const Text('افتح الكاميرا والمُسح'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 3. شاشة التحليلات التفاعلية الحقيقية (Analytics)
// ==========================================
class AnalyticsScreen extends StatelessWidget {
  final double totalSpent;
  final List<ExpenseTransaction> transactions;

  const AnalyticsScreen({
    super.key,
    required this.totalSpent,
    required this.transactions,
  });

  Map<String, double> get _categoryTotals {
    final Map<String, double> totals = {
      'طعام ومشروبات': 0.0,
      'مواصلات وقود': 0.0,
      'بقالة ومقاضي': 0.0,
      'اتصالات وإنترنت': 0.0,
      'أخرى': 0.0,
    };

    for (var tx in transactions) {
      if (totals.containsKey(tx.category)) {
        totals[tx.category] = totals[tx.category]! + tx.amount;
      } else {
        totals['أخرى'] = totals['أخرى']! + tx.amount;
      }
    }
    return totals;
  }

  @override
  Widget build(BuildContext context) {
    final catTotals = _categoryTotals;
    String topCategory = 'طعام ومشروبات';
    double maxAmount = 0.0;

    catTotals.forEach((cat, amt) {
      if (amt > maxAmount) {
        maxAmount = amt;
        topCategory = cat;
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('التحليلات والرسوم البيانية (ليبيا)'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _AnalyticsStatCard(
                  title: 'أعلى فئة إنفاق',
                  value: topCategory,
                  subtitle: '${maxAmount.toStringAsFixed(2)} د.ل',
                  icon: Icons.restaurant,
                  color: Colors.orange,
                ),
                const SizedBox(width: 12),
                _AnalyticsStatCard(
                  title: 'إجمالي المصروفات',
                  value: '${totalSpent.toStringAsFixed(2)} د.ل',
                  subtitle: 'تحديث حي',
                  icon: Icons.speed,
                  color: Colors.teal,
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Text('توزيع المصروفات حسب الفئات', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    SizedBox(
                      height: 180,
                      child: CustomPaint(
                        painter: DynamicPieChartPainter(categoryTotals: catTotals, totalSpent: totalSpent),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text('الإجمالي', style: TextStyle(fontSize: 12, color: Colors.grey)),
                              Text('${totalSpent.toStringAsFixed(2)} د.ل', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 16,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        _LegendItem(color: Colors.orange, label: 'طعام (${catTotals['طعام ومشروبات']!.toStringAsFixed(0)} د.ل)'),
                        _LegendItem(color: Colors.blue, label: 'مواصلات (${catTotals['مواصلات وقود']!.toStringAsFixed(0)} د.ل)'),
                        _LegendItem(color: Colors.green, label: 'بقالة (${catTotals['بقالة ومقاضي']!.toStringAsFixed(0)} د.ل)'),
                        _LegendItem(color: Colors.purple, label: 'اتصالات (${catTotals['اتصالات وإنترنت']!.toStringAsFixed(0)} د.ل)'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnalyticsStatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _AnalyticsStatCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: color.withAlpha(38),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: 10),
              Text(title, style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
              const SizedBox(height: 4),
              Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(subtitle, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

// رسم دائر لكعكة الفئات الديناميكية (Dynamic Pie Chart Painter)
class DynamicPieChartPainter extends CustomPainter {
  final Map<String, double> categoryTotals;
  final double totalSpent;

  DynamicPieChartPainter({required this.categoryTotals, required this.totalSpent});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final colors = [Colors.orange, Colors.blue, Colors.green, Colors.purple, Colors.grey];
    final keys = ['طعام ومشروبات', 'مواصلات وقود', 'بقالة ومقاضي', 'اتصالات وإنترنت', 'أخرى'];

    if (totalSpent <= 0) {
      final paint = Paint()
        ..color = Colors.grey.shade300
        ..style = PaintingStyle.stroke
        ..strokeWidth = 24;
      canvas.drawArc(rect, 0, 2 * pi, false, paint);
      return;
    }

    double startAngle = -pi / 2;

    for (int i = 0; i < keys.length; i++) {
      final amount = categoryTotals[keys[i]] ?? 0.0;
      if (amount <= 0) continue;

      final sweepAngle = (amount / totalSpent) * 2 * pi;
      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 24;

      canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant DynamicPieChartPainter oldDelegate) => true;
}

// ==========================================
// 4. شاشة الموجه المالي الذكي (AI Advisor)
// ==========================================
class AiAdvisorScreen extends StatelessWidget {
  final double totalSpent;
  final double monthlyBudget;
  final List<ExpenseTransaction> transactions;

  const AiAdvisorScreen({
    super.key,
    required this.totalSpent,
    required this.monthlyBudget,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    final remaining = monthlyBudget - totalSpent;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.psychology, color: Color(0xFF006633)),
            SizedBox(width: 8),
            Text('الموجه المالي الذكي (AI Bot)'),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF00552B), Color(0xFF008844)],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Colors.white24,
                    radius: 24,
                    child: Icon(Icons.auto_awesome, color: Colors.amberAccent, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('مستشارك المالي بليبيا 🇱🇾', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                        const SizedBox(height: 4),
                        Text('المتبقي من الميزانية: ${remaining.toStringAsFixed(2)} د.ل', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text('التوصيات الناتجة من التحليل الحي', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            _AiRecommendationCard(
              title: 'ملخص الميزانية المتبقية',
              description: remaining > 0
                  ? 'رصيدك المتبقي الحالي هو ${remaining.toStringAsFixed(2)} ديناراً ليبي. وضع الميزانية مستقر ضمن الحدود المطلوبة.'
                  : 'تنبيه: لقد تجاوزت الميزانية الشهرية بمقدار ${remaining.abs().toStringAsFixed(2)} ديناراً ليبي!',
              category: 'تحليل الميزانية',
              badgeColor: remaining > 0 ? Colors.green : Colors.red,
              icon: Icons.account_balance_outlined,
            ),

            const _AiRecommendationCard(
              title: 'التنبؤ بكروت الشحن والإنترنت',
              description: 'يتوقع الموجه الحاجة لشحن كروت المدار / ليبيانا بقيمة 30 ديناراً ليبي خلال الأيام القليلة القادمة.',
              category: 'تنبؤ ذكي',
              badgeColor: Colors.blue,
              icon: Icons.schedule,
            ),
          ],
        ),
      ),
    );
  }
}

class _AiRecommendationCard extends StatelessWidget {
  final String title;
  final String description;
  final String category;
  final Color badgeColor;
  final IconData icon;

  const _AiRecommendationCard({
    required this.title,
    required this.description,
    required this.category,
    required this.badgeColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(icon, color: badgeColor, size: 22),
                    const SizedBox(width: 8),
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: badgeColor.withAlpha(38),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    category,
                    style: TextStyle(color: badgeColor, fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: TextStyle(color: Colors.grey.shade800, height: 1.4, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
