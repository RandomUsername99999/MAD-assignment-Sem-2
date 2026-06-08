import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:useful_app/presentation/themes/gradient_theme_extension.dart';
import 'package:useful_app/providers/controllers/calendar_controller.dart';
import 'package:useful_app/providers/service_providers.dart';

class AddItemSheet extends ConsumerStatefulWidget {
  final DateTime selectedDay;

  const AddItemSheet({super.key, required this.selectedDay});

  @override
  ConsumerState<AddItemSheet> createState() => _AddItemSheetState();
}

class _AddItemSheetState extends ConsumerState<AddItemSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  
  bool _isTask = true;
  TimeOfDay _startTime = const TimeOfDay(hour: 8, minute: 0);
  double _duration = 1.0;
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final token = await ref.read(storageServiceProvider).getToken() ?? '';

      if (_isTask) {
        final startDateTime = DateTime(
          widget.selectedDay.year,
          widget.selectedDay.month,
          widget.selectedDay.day,
          _startTime.hour,
          _startTime.minute,
        );

        await ref.read(calendarControllerProvider.notifier).handleAddTask(
              token: token,
              title: _titleController.text,
              description: _descController.text.isNotEmpty ? _descController.text : null,
              start: startDateTime,
              duration: _duration,
            );
      } else {
        await ref.read(calendarControllerProvider.notifier).handleAddEvent(
              token: token,
              title: _titleController.text,
              description: _descController.text.isNotEmpty ? _descController.text : null,
              date: widget.selectedDay,
            );
      }
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${_isTask ? "Task" : "Event"} created successfully')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cardGradient = Theme.of(context).extension<AppGradientTheme>()?.cardGradient ??
        const LinearGradient(colors: [Colors.black54, Colors.black87]);
    final bgGradient = Theme.of(context).extension<AppGradientTheme>()?.bgGradient ??
        const LinearGradient(colors: [Colors.black54, Colors.black87]);
    final outlineColor = Theme.of(context).extension<AppGradientTheme>()?.cardOutlineColor ??
        Colors.white24;
    final accentColor = cardGradient.colors.first;
    final secondaryColor = Theme.of(context).colorScheme.secondary;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardTextColor = isDark ? Colors.white : Colors.black87;
    final cardSubtextColor = isDark ? Colors.white70 : Colors.black54;
    final titleColor = Theme.of(context).colorScheme.secondary;

    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        top: 20,
        left: 20,
        right: 20,
      ),
      decoration: BoxDecoration(
        gradient: bgGradient,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(
          top: BorderSide(color: outlineColor, width: 1),
          left: BorderSide(color: outlineColor, width: 0.5),
          right: BorderSide(color: outlineColor, width: 0.5),
        ),
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Add New Schedule Item",
                    style: TextStyle(color: titleColor, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: Icon(Icons.close, color: titleColor.withValues(alpha: 0.7)),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Segmented Toggle
              Container(
                decoration: BoxDecoration(
                  color: isDark ? Colors.black26 : Colors.black.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(4),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _isTask = true),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: _isTask ? accentColor : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "Task (Timetable/Lecture)",
                            style: TextStyle(
                              color: _isTask
                                  ? (Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black)
                                  : titleColor.withValues(alpha: 0.6),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _isTask = false),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: !_isTask ? secondaryColor : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "Event (Personal)",
                            style: TextStyle(
                              color: !_isTask
                                  ? (Theme.of(context).brightness == Brightness.dark ? Colors.black : Colors.white)
                                  : titleColor.withValues(alpha: 0.6),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _titleController,
                style: TextStyle(color: cardTextColor),
                decoration: InputDecoration(
                  labelText: "Title",
                  labelStyle: TextStyle(color: cardSubtextColor),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: cardSubtextColor.withValues(alpha: 0.3)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: _isTask ? accentColor : secondaryColor),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (val) => val == null || val.trim().isEmpty ? "Title is required" : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _descController,
                maxLines: 2,
                style: TextStyle(color: cardTextColor),
                decoration: InputDecoration(
                  labelText: "Description (Optional)",
                  labelStyle: TextStyle(color: cardSubtextColor),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: cardSubtextColor.withValues(alpha: 0.3)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: _isTask ? accentColor : secondaryColor),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              if (_isTask) ...[
                // Time & Duration Fields for Task
                Row(
                  children: [
                    Expanded(
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text("Start Time", style: TextStyle(color: cardSubtextColor, fontSize: 13)),
                        subtitle: Text(
                          _startTime.format(context),
                          style: TextStyle(color: cardTextColor, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        trailing: Icon(Icons.access_time, color: accentColor),
                        onTap: () async {
                          final selected = await showTimePicker(
                            context: context,
                            initialTime: _startTime,
                          );
                          if (selected != null) {
                            setState(() => _startTime = selected);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Duration (Hours)", style: TextStyle(color: cardSubtextColor, fontSize: 13)),
                          const SizedBox(height: 4),
                          DropdownButtonFormField<double>(
                            value: _duration,
                            dropdownColor: isDark ? const Color(0xFF1E1E2C) : Colors.white,
                            style: TextStyle(color: cardTextColor, fontSize: 16, fontWeight: FontWeight.bold),
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: cardSubtextColor.withValues(alpha: 0.3)),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            items: [0.5, 1.0, 1.5, 2.0, 3.0, 4.0, 5.0, 6.0]
                                .map((d) => DropdownMenuItem(
                                      value: d,
                                      child: Text("${d}h"),
                                    ))
                                .toList(),
                            onChanged: (val) {
                              if (val != null) {
                                setState(() => _duration = val);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],

              ElevatedButton(
                onPressed: _isLoading ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isTask ? accentColor : secondaryColor,
                  foregroundColor: _isTask
                      ? (Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black)
                      : (Theme.of(context).brightness == Brightness.dark ? Colors.black : Colors.white),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: _isLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: _isTask
                              ? (Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black)
                              : (Theme.of(context).brightness == Brightness.dark ? Colors.black : Colors.white),
                        ),
                      )
                    : Text(
                        "Create ${_isTask ? "Task" : "Event"}",
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
