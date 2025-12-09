import 'package:flutter/material.dart';
import 'package:yomiyati_smart/services/local_storage.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class Task {
  String title;
  bool isCompleted;
  String priority;

  Task(this.title, this.isCompleted, this.priority);

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'isCompleted': isCompleted,
      'priority': priority,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      map['title'] ?? '',
      map['isCompleted'] ?? false,
      map['priority'] ?? 'متوسط',
    );
  }
}

class _TasksPageState extends State<TasksPage> {
  TextEditingController taskController = TextEditingController();
  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  // تحميل المهام المحفوظة
  void _loadTasks() {
    final savedTasks = localStorage.get('tasks');

    if (savedTasks is List) {
      tasks = savedTasks.map((item) {
        if (item is Map<String, dynamic>) {
          return Task.fromMap(item);
        }
        return Task('مهمة غير معروفة', false, 'متوسط');
      }).toList();
    }

    if (tasks.isEmpty) {
      // بيانات أولية
      tasks = [
        Task("تسليم واجب الفلاتر", false, "عالي"),
        Task("قراءة فصل من الكتاب", true, "متوسط"),
        Task("شراء مستلزمات الدراسة", false, "منخفض"),
        Task("مراجعة للامتحان", false, "عالي"),
      ];
      _saveTasks();
    }
  }

  // حفظ المهام
  void _saveTasks() {
    final tasksMap = tasks.map((task) => task.toMap()).toList();
    localStorage.set('tasks', tasksMap);
    print('💾 تم حفظ ${tasks.length} مهمة');
  }

  void addTask() {
    if (taskController.text.isNotEmpty) {
      setState(() {
        tasks.add(Task(taskController.text, false, "متوسط"));
        taskController.clear();
        _saveTasks();
      });
    }
  }

  void toggleTask(int index) {
    setState(() {
      tasks[index].isCompleted = !tasks[index].isCompleted;
      _saveTasks();
    });
  }

  // حساب المهام المكتملة
  int get completedCount {
    return tasks.where((task) => task.isCompleted).length;
  }

  // حساب المهام قيد العمل
  int get inProgressCount {
    return tasks.length - completedCount;
  }

  // دالة لحذف مهمة
  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
      _saveTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('مهامي'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
          children: [
      // إضافة مهمة جديدة
      Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: taskController,
              decoration: InputDecoration(
                labelText: "أضف مهمة جديدة",
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: Icon(Icons.add),
                  onPressed: addTask,
                ),
              ),
              onSubmitted: (_) => addTask(),
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: addTask,
            child: Text("إضافة"),
          ),
        ],
      ),
    ),

    // قائمة المهام
    Expanded(
    child: tasks.isEmpty
    ? Center(
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [Icon(Icons.checklist, size: 80, color: Colors.grey[300]),
    SizedBox(height: 20),
    Text(
    "لا توجد مهام حالياً",
    style: TextStyle(fontSize: 18, color: Colors.grey),
    ),
    Text(
    "أضف مهمة جديدة لتبدأ",
    style: TextStyle(color: Colors.grey[500]),
    ),
    ],
    ),
    )
        : ListView.builder(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    itemCount: tasks.length,
    itemBuilder: (context, index) {
    return Dismissible(
    key: Key('task_$index'),
    direction: DismissDirection.endToStart,
    background: Container(
    color: Colors.red,
    alignment: Alignment.centerRight,
    padding: EdgeInsets.only(right: 20),
    child: Icon(Icons.delete, color: Colors.white),
    ),
    onDismissed: (_) => deleteTask(index),
    child: Card(
    margin: const EdgeInsets.only(bottom: 10),
    color: tasks[index].isCompleted ? Colors.green[50] : null,
    child: ListTile(
    leading: Checkbox(
    value: tasks[index].isCompleted,
    onChanged: (value) => toggleTask(index),
    ),
    title: Text(
    tasks[index].title,
    style: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    decoration: tasks[index].isCompleted
    ? TextDecoration.lineThrough
        : TextDecoration.none,
    color: tasks[index].isCompleted ? Colors.grey[600] : Colors.black,
    ),
    ),
    subtitle: Text(
    "أولوية: ${tasks[index].priority}",
    style: TextStyle(fontSize: 14),
    ),
    trailing: _getPriorityIcon(tasks[index].priority),
    onTap: () => toggleTask(index),
    onLongPress: () {
    // تعديل المهمة
    _editTask(context, index);
    },
    ),
    ),
    );
    },
    ),
    ),

    // إحصائية ديناميكية
    Container(
    padding: const EdgeInsets.all(20.0),
    decoration: BoxDecoration(
    color: Colors.grey[100],
    borderRadius: BorderRadius.only(
    topLeft: Radius.circular(20),
    topRight: Radius.circular(20),
    ),
    ),
    child: Column(
    children: [
    Text(
    "إحصائية المهام",
    style: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    ),
    ),
    const SizedBox(height: 15),
    Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [_buildStat("مكتمل", "$completedCount", Icons.check_circle, Colors.green),
      _buildStat("إجمالي", "${tasks.length}", Icons.list, Colors.blue),
      _buildStat(
        "نسبة الإنجاز",
        tasks.isEmpty ? "0%" : "${((completedCount / tasks.length) * 100).toInt()}%",
        Icons.trending_up,
        Colors.orange,
      ),
    ],
    ),
      SizedBox(height: 10),
      LinearProgressIndicator(
        value: tasks.isEmpty ? 0 : completedCount / tasks.length,
        backgroundColor: Colors.grey[300],
        color: Colors.green,
        minHeight: 8,
      ),
    ],
    ),
    ),
          ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          taskController.text = '';
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text("إضافة مهمة جديدة"),
              content: TextField(
                controller: taskController,
                decoration: InputDecoration(
                  hintText: "اكتب المهمة هنا...",
                  border: OutlineInputBorder(),
                ),
                autofocus: true,
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("إلغاء"),
                ),
                ElevatedButton(
                  onPressed: () {
                    addTask();
                    Navigator.pop(context);
                  },
                  child: Text("إضافة"),
                ),
              ],
            ),
          );
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }

  Widget _getPriorityIcon(String priority) {
    Color color;
    IconData icon;

    switch (priority) {
      case "عالي":
        color = Colors.red;
        icon = Icons.arrow_upward;
        break;
      case "متوسط":
        color = Colors.orange;
        icon = Icons.horizontal_rule;
        break;
      default:
        color = Colors.green;
        icon = Icons.arrow_downward;
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          SizedBox(width: 4),
          Text(
            priority,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String title, String value, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 5),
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

  void _editTask(BuildContext context, int index) {
    TextEditingController editController = TextEditingController(text: tasks[index].title);
    String selectedPriority = tasks[index].priority;showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: Text("تعديل المهمة"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: editController,
                  decoration: InputDecoration(
                    labelText: "نص المهمة",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 15),
                Text("اختر الأولوية:"),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _priorityChip("عالي", selectedPriority, Colors.red, () {
                      setState(() => selectedPriority = "عالي");
                    }),
                    _priorityChip("متوسط", selectedPriority, Colors.orange, () {
                      setState(() => selectedPriority = "متوسط");
                    }),
                    _priorityChip("منخفض", selectedPriority, Colors.green, () {
                      setState(() => selectedPriority = "منخفض");
                    }),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("إلغاء"),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    tasks[index] = Task(editController.text, tasks[index].isCompleted, selectedPriority);
                    _saveTasks();
                  });
                  Navigator.pop(context);
                },
                child: Text("حفظ"),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _priorityChip(String label, String selected, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected == label ? color : color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected == label ? Colors.white : color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}