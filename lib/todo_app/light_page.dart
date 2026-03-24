import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'task.dart';
import 'filter_button.dart';

class LightPage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDark;

  const LightPage({super.key, required this.onToggleTheme, required this.isDark});

  @override
  State<LightPage> createState() => _LightPageState();
}

class _LightPageState extends State<LightPage> {
  final TextEditingController _controller = TextEditingController();
  List<Task> tasks = [];
  Filter selectedFilter = Filter.all;

  void _addTask() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      tasks.add(Task(title: _controller.text.trim()));
      _controller.clear();
    });
  }

  void _clearCompleted() {
    setState(() {
      tasks.removeWhere((task) => task.isDone);
    });
  }

  void _setFilter(Filter filter) {
    setState(() {
      selectedFilter = filter;
    });
  }

  List<Task> get filteredTasks {
    switch (selectedFilter) {
      case Filter.active:
        return tasks.where((t) => !t.isDone).toList();
      case Filter.completed:
        return tasks.where((t) => t.isDone).toList();
      case Filter.all:
      default:
        return tasks;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textColor = widget.isDark ? Colors.white : Colors.black;

    return Scaffold(
      body: Stack(
        children: [
          Container(color: widget.isDark ? Colors.black : Colors.white),

          Column(
            children: [
              SizedBox(
                width: double.infinity,
                height: 150,
                child: Image.asset("images/header.png", fit: BoxFit.cover),
              ),
              const SizedBox(height: 70),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: widget.isDark ? Colors.grey[900] : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: filteredTasks.isEmpty
                              ? Center(
                            child: Text("No tasks yet",
                                style: TextStyle(color: textColor)),
                          )
                              : ListView.builder(
                            itemCount: filteredTasks.length,
                            itemBuilder: (context, index) {
                              final task = filteredTasks[index];
                              return ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      task.isDone = !task.isDone;
                                    });
                                  },
                                  child: SvgPicture.asset(
                                    task.isDone
                                        ? 'icons/checked.svg'
                                        : 'icons/unchecked.svg',
                                    width: 20,
                                    height: 20,
                                  ),
                                ),
                                title: Text(
                                  task.title,
                                  style: TextStyle(
                                    color: textColor,
                                    decoration: task.isDone
                                        ? TextDecoration.lineThrough
                                        : null,
                                    decorationThickness:
                                    task.isDone ? 2.0 : null,
                                  ),
                                ),
                                trailing: IconButton(
                                  icon: Icon(
                                    Icons.close,
                                    size: 18,
                                    color: widget.isDark
                                        ? Colors.white70
                                        : Colors.black54,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      tasks.remove(task);
                                    });
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("${filteredTasks.length} Items result",
                                style: TextStyle(color: textColor)),
                            TextButton.icon(
                              onPressed: _clearCompleted,
                              icon: SvgPicture.asset('icons/trash.svg',
                                  color: Colors.red, width: 15, height: 15),
                              label: const Text(
                                "Clear Completed",
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: widget.isDark ? Colors.grey[850] : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      FilterButton(
                        text: "All",
                        filter: Filter.all,
                        selectedFilter: selectedFilter,
                        isDark: widget.isDark,
                        onTap: _setFilter,
                      ),
                      FilterButton(
                        text: "Active",
                        filter: Filter.active,
                        selectedFilter: selectedFilter,
                        isDark: widget.isDark,
                        onTap: _setFilter,
                      ),
                      FilterButton(
                        text: "Completed",
                        filter: Filter.completed,
                        selectedFilter: selectedFilter,
                        isDark: widget.isDark,
                        onTap: _setFilter,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          Positioned(
            top: 60,
            left: 20,
            child: IconButton(
              icon: SvgPicture.asset("icons/todo.svg", width: 20, height: 20),
              onPressed: () {},
            ),
          ),
          Positioned(
            top: 60,
            right: 20,
            child: CircleAvatar(
              backgroundColor: widget.isDark ? Colors.black26 : Colors.white24,
              radius: 22,
              child: IconButton(
                onPressed: widget.onToggleTheme,
                icon: SvgPicture.asset(
                  widget.isDark ? "icons/light.svg" : "icons/moon.svg",
                  width: 23,
                  height: 23,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          Positioned(
            top: 130,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: widget.isDark ? Colors.grey[800] : Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: "Add a new task...",
                        hintStyle: TextStyle(
                          fontSize: 18,
                          color: widget.isDark ? Colors.white54 : Colors.black38,
                        ),
                        border: InputBorder.none,
                      ),
                      style: TextStyle(
                          color: widget.isDark ? Colors.white : Colors.black),
                    ),
                  ),
                  IconButton(
                    icon: SvgPicture.asset(
                      widget.isDark ? "icons/plus_dark.svg" : "icons/plus_light.svg",
                      width: 15,
                      height: 15,
                      color: Colors.blue,
                    ),
                    onPressed: _addTask,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}