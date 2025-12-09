import 'package:flutter/material.dart';

class CreationsPage extends StatefulWidget {
  const CreationsPage({super.key});

  @override
  State<CreationsPage> createState() => _CreationsPageState();
}

class _CreationsPageState extends State<CreationsPage> {
  List<String> quotes = [
    "لا تيأس من الحياة، فاليوم يحمل في طياته أملاً جديداً",
    "التعلم هو بداية التغيير، والتغيير هو بداية التميز",
    "أفضل استثمار هو الاستثمار في نفسك وفي تعليمك",
  ];

  List<Map<String, dynamic>> books = [
    {"title": "العادات الذرية", "author": "جيمس كلير", "progress": 0.7},
    {"title": "فن التفكير بوضوح", "author": "رولف دوبلي", "progress": 0.4},
    {"title": "الأب الغني والأب الفقير", "author": "روبرت كيوساكي", "progress": 0.9},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              const Text(
              "إبداعاتي واهتماماتي",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            // اقتباسات أحبها
            Card(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.format_quote, color: Colors.purple),
                        SizedBox(width: 10),
                        Text(
                          "اقتباسات أحبها",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    for (var quote in quotes)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.purple[50],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            quote,
                            style: const TextStyle(fontSize: 16),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // كتب أقرأها
            Card(
                child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      const Text(
                      "كتب أقرأها حالياً",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    for (var book in books)
                Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book["title"],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        book["author"],
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  "${(book["progress"] * 100).toInt()}%",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
              ),
                const SizedBox(height: 5),
                LinearProgressIndicator(
                  value: book["progress"],
                  backgroundColor: Colors.grey[200],
                  color: Colors.blue,
                ),
              ],
            ),
                ),
                      ],
                    ),
                ),
            ),

            const SizedBox(height: 20),

            // أماكن أريد زيارتها
            Card(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "أماكن أريد زيارتها",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        _buildPlaceChip("مكة المكرمة", Icons.mosque),
                        _buildPlaceChip("البحر الميت", Icons.water),
                        _buildPlaceChip("نفق المطار - جدة", Icons.tune),
                        _buildPlaceChip("جبل شمر", Icons.landscape),
                        _buildPlaceChip("وادي الدواسر", Icons.park),
                        _buildPlaceChip("العلا", Icons.history_edu),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // أفكار مشاريع مستقبلية
            Card(
                child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                        Text(
                        "أفكار مشاريع مستقبلية",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,),
                        ),
                          SizedBox(height: 15),
                          ListTile(
                            leading: Icon(Icons.lightbulb_outline, color: Colors.amber),
                            title: Text("تطبيق لتعليم الأطفال البرمجة"),
                          ),
                          ListTile(
                            leading: Icon(Icons.lightbulb_outline, color: Colors.amber),
                            title: Text("منصة لتبادل الكتب بين الطلاب"),
                          ),
                          ListTile(
                            leading: Icon(Icons.lightbulb_outline, color: Colors.amber),
                            title: Text("نظام ذكي لإدارة وقت الدراسة"),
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

  Widget _buildPlaceChip(String place, IconData icon) {
    return Chip(
      avatar: Icon(icon, size: 18),
      label: Text(place),
      backgroundColor: Colors.teal[50],
    );
  }
}