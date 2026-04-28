import 'package:flutter/material.dart';
import 'package:smart_to_do/screens/add_edit.dart';
import 'package:smart_to_do/models/task model.dart';
import 'package:smart_to_do/services/Local_storage_service.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [];
  final LocalStorageService _storageService = LocalStorageService(); // تعريف الخدمة

  @override
  void initState() {
    super.initState();
    _refreshTasks(); 
  }

  
  Future<void> _loadTasks() async {
    try {
      final data = await _storageService.getTasks();
      setState(() {
        tasks = data;
      });
    } catch (e) {
      debugPrint("Error loading tasks: $e");
    }
  }

  
  void _deleteTask(int? id) async {
    if (id != null) {
      await _storageService.deleteTask(id);
      await _loadTasks(); 
    } else {
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Cannot delete: Task ID is null")),
      );
    }
  }
  Future<void> _refreshTasks() async {
    final data = await _storageService.getTasks();
    setState(() {
      tasks = data;
      
      tasks.sort((a, b) {
        if (a.data == null && b.data == null) return 0;
        if (a.data == null) return 1;
        if (b.data == null) return -1;
        return a.data!.compareTo(b.data!);
      });
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 241, 209, 220),
      appBar: AppBar(
       centerTitle: true,
  toolbarHeight: 100,
        backgroundColor:Color.fromARGB(255, 241, 133, 171),
        title:
        Container(
          padding: EdgeInsets.symmetric(
            vertical: 16,
            horizontal:30,
          
        ) ,
          decoration: BoxDecoration(
              color: Color.fromARGB(255, 241, 209, 220),
              borderRadius: BorderRadius.circular(20),

            ),
       child:  Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.lightbulb_rounded, color: Colors.yellow, size:40),
            SizedBox(width: 5),
           Text('Smart To-Do Manager', style: TextStyle(
            color: const Color.fromARGB(255, 241, 87, 139),
            fontWeight: FontWeight.w900,
            fontSize: 30,
           ),
           ),
          ],
        ),
        ),
      ),
      
     body: tasks.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.lightbulb_outline,
                    size: 80,
                    color: Color.fromARGB(255, 231, 235, 10),
                    
                
                  ),
                  SizedBox(height: 20),
                  Text(
                    'No tasks yet!',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    'You have no tasks added.',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                     
                  ),
                ],
              ),
            )
          : ListView.builder(
           
              padding: const EdgeInsets.all(16),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                ListTile(
            title: Text(
            task.title, 
         style: TextStyle(
           fontSize: 18,
          fontWeight: FontWeight.w700,
     
         decoration: task.isDone ? TextDecoration.lineThrough : TextDecoration.none,
     
      color: task.isDone ? Colors.grey : Colors.black,
    ),
  ),
                );
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              task.title,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                         
                          
                    IconButton(
                         icon: Icon(
                     task.isDone ? Icons.check_circle : Icons.check_circle_outline,
                    color: Colors.green,
                 ),
                   onPressed: () async {
                       setState(() {
                     task.isDone = true; 
                });
                    await Future.delayed(const Duration(milliseconds: 800));

                     _deleteTask(task.id);
  },
),
    
   
    IconButton(
      icon: const Icon(Icons.edit, color: Colors.blue),
      onPressed: () async {
       
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AddEditScreen(task: task),
          ),
        );

       
        if (result == true) {
          _loadTasks();
        }
      },
    ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _deleteTask(task.id),
                          ),
                        ],
                      ),
                      if (task.description.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Text(task.description,
                              style: const TextStyle(color: Colors.black87)),
                        ),
                      if (task.data != null || task.time != null)
                        Row(
                          children: [
                            const Icon(Icons.calendar_today,
                                size: 16, color: Colors.grey),
                            const SizedBox(width: 6),
                            Text(
                              task.data != null
                                  ? '${task.data!.day}/${task.data!.month}/${task.data!.year}'
                                  : '',
                              style: const TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(width: 10),
                            if (task.time != null) ...[
                              const Icon(Icons.access_time,
                                  size: 16, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                task.time!.format(context),
                                style: const TextStyle(color: Colors.grey),
                              ),
                            ],
                          ],
                        ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
         
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddEditScreen(),
            ),
          );

         
          if (result == true) {
            _loadTasks();
          }
        },
        backgroundColor: const Color.fromARGB(255, 241, 133, 171),
        child: const Icon(Icons.add,
            color: Color.fromARGB(255, 241, 209, 220), size: 40),
      ),
    );
  }
}