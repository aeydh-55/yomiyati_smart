import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // البيانات القابلة للتعديل
  String userName = "عائض الصفواني";
  String userMajor = "طالب علوم حاسب - السنة الثالثة";
  String userAge = "21 سنة";
  List<String> hobbies = ["البرمجة", "القراءة", "الرياضة", "التصميم", "تعلم لغات"];

  // العدادات
  int tasksCompleted = 0;
  int activeDays = 0;
  int learningHours = 0;

  // دالة تخزين محلية بسيطة (بدون ملف خارجي)
  final Map<String, dynamic> _localStorage = {};

  void _saveLocal(String key, dynamic value) {
    _localStorage[key] = value;
    print('💾 تم حفظ: $key = $value');
  }

  dynamic _getLocal(String key, [dynamic defaultValue]) {
    return _localStorage[key] ?? defaultValue;
  }

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // تحميل البيانات المحفوظة
  void _loadUserData() {
    // تحميل البيانات الأساسية (محاكاة)
    final userData = _getLocal('user_data', {});

    setState(() {
      userName = userData['name'] ?? "عائض الصفواني";
      userMajor = userData['major'] ?? "طالب علوم حاسب - السنة الثالثة";
      userAge = userData['age'] ?? "21 سنة";
      hobbies = List<String>.from(userData['hobbies'] ?? hobbies);

      // تحميل العدادات
      tasksCompleted = _getLocal('tasks_completed', 0);
      activeDays = _getLocal('active_days', 0);
      learningHours = _getLocal('learning_hours', 0);
    });
  }

  // حفظ البيانات
  void _saveUserData() {
    final userData = {
      'name': userName,
      'major': userMajor,
      'age': userAge,
      'hobbies': hobbies,
    };
    _saveLocal('user_data', userData);
    print('💾 تم حفظ بيانات المستخدم');
  }

  // دالة لعرض حوار التعديل
  void _showEditDialog(BuildContext context) {
    TextEditingController nameController = TextEditingController(text: userName);
    TextEditingController majorController = TextEditingController(text: userMajor);
    TextEditingController ageController = TextEditingController(text: userAge);
    TextEditingController hobbyController = TextEditingController();

    showDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(
              builder: (context, setState) {
                return AlertDialog(
                    title: Text("تعديل الملف الشخصي"),
                    content: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                          TextField(
                          controller: nameController,
                          decoration: InputDecoration(
                            labelText: "الاسم",
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.person),
                          ),
                        ),
                        SizedBox(height: 10),
                        TextField(
                          controller: majorController,
                          decoration: InputDecoration(
                            labelText: "التخصص",
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.school),
                          ),
                        ),
                        SizedBox(height: 10),
                        TextField(
                          controller: ageController,
                          decoration: InputDecoration(
                            labelText: "العمر",
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.cake),
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "الهوايات الحالية:",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                            SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: hobbies.map((hobby) {
                                return Chip(
                                  label: Text(hobby),
                                  backgroundColor: Colors.blue[50],
                                  deleteIcon: Icon(Icons.close, size: 16),
                                  onDeleted: () {
                                    setState(() {
                                      hobbies.remove(hobby);
                                    });
                                  },
                                );
                              }).toList(),
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: hobbyController,
                                    decoration: InputDecoration(
                                      labelText: "أضف هواية جديدة",
                                      border: OutlineInputBorder(),
                                      prefixIcon: Icon(Icons.add),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                ElevatedButton(
                                  onPressed: () {
                                    if (hobbyController.text.isNotEmpty) {
                                      setState(() {
                                        hobbies.add(hobbyController.text);
                                        hobbyController.clear();
                                      });
                                    }
                                  },
                                  child: Text("إضافة"),
                                ),
                              ],
                            ),
                          ],
                        ),
                    ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("إلغاء", style: TextStyle(color: Colors.red)),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // حفظ التغييرات
                        setState(() {
                          userName = nameController.text;
                          userMajor = majorController.text;
                          userAge = ageController.text;
                        });

                        _saveUserData(); // حفظ في التخزين المحلي
                        Navigator.pop(context);

                        // إظهار رسالة نجاح
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("تم تحديث الملف الشخصي بنجاح"),
                            backgroundColor: Colors.green,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      child: Text("حفظ التغييرات"),
                    ),
                  ],
                );
              },
          );
        },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('ملفي الشخصي'),
          backgroundColor: Colors.blue,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
            // الصورة الشخصية
            CircleAvatar(
            radius: 60,
            backgroundColor: Colors.blue[100],
            child: Icon(
              Icons.person,
              size: 60,
              color: Colors.blue,
            ),
          ),
          SizedBox(height: 20),// الاسم والمعلومات
            Text(
              userName,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              userMajor,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 10),
            Text(
              "العمر: $userAge",
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 30),

            // إحصائيات شخصية
            Card(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "إحصائياتي",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatItem("المهام", "$tasksCompleted", Icons.check_circle, Colors.green),
                        _buildStatItem("أيام", "$activeDays", Icons.calendar_today, Colors.blue),
                        _buildStatItem("ساعات", "$learningHours", Icons.timer, Colors.orange),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            // هواياتي
            Card(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "هواياتي",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.edit, size: 20),
                          onPressed: () {
                            _showEditDialog(context);
                          },
                          tooltip: "تعديل الهوايات",
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: hobbies.map((hobby) {
                        return Chip(
                          label: Text(hobby),
                          backgroundColor: Colors.blue[50],
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            // إنجازاتي الشهرية
            Card(
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    Text(
                    "إنجازاتي الشهرية",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),SizedBox(height: 15),
                      _buildProgress("قراءة الكتب", 0.7, Colors.green),
                      _buildProgress("حل مسائل برمجة", 0.9, Colors.blue),
                      _buildProgress("ممارسة الرياضة", 0.5, Colors.orange),
                      _buildProgress("تعلم مهارة جديدة", 0.3, Colors.purple),
                    ],
                  ),
                ),
            ),

              SizedBox(height: 20),

              // أهدافي القصيرة
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "أهدافي القصيرة",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      _buildGoalItem("إنهاء مشروع الفلاتر", true),
                      _buildGoalItem("قراءة كتابين هذا الشهر", false),
                      _buildGoalItem("تعلم أساسيات Python", false),
                      _buildGoalItem("تحسين مستوى اللغة الإنجليزية", false),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              // أزرار التحكم
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        _showEditDialog(context);
                      },
                      style: ElevatedButton.styleFrom(
                        primary: Colors.blue, // هنا تصحيح backgroundColor
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.edit),
                          SizedBox(width: 8),
                          Text("تعديل الملف"),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      // زيادة العدادات
                      setState(() {
                        tasksCompleted++;
                        activeDays++;
                        learningHours += 2;
                      });

                      // حفظ العدادات
                      _saveLocal('tasks_completed', tasksCompleted);
                      _saveLocal('active_days', activeDays);
                      _saveLocal('learning_hours', learningHours);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("تم تحديث الإحصائيات"),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        Icon(Icons.refresh),
                        SizedBox(width: 8),
                        Text("تحديث"),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
    );
  }

  Widget _buildProgress(String title, double value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Text("${(value * 100).toInt()}%"),
      ],
    ),
    SizedBox(height: 5),
    LinearProgressIndicator(value: value,
      backgroundColor: Colors.grey[200],
      color: color,
    ),
        SizedBox(height: 10),
      ],
    );
  }

  Widget _buildGoalItem(String goal, bool completed) {
    return ListTile(
      leading: Icon(
        completed ? Icons.check_circle : Icons.radio_button_unchecked,
        color: completed ? Colors.green : Colors.grey,
      ),
      title: Text(
        goal,
        style: TextStyle(
          decoration: completed ? TextDecoration.lineThrough : TextDecoration.none,
        ),
      ),
    );
  }

  Widget _buildStatItem(String title, String value, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        SizedBox(height: 5),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}