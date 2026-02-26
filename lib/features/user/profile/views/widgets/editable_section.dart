import 'package:flutter/material.dart';
import 'package:pulse_care/app/my_app.dart';
import 'package:pulse_care/features/user/settings/views/widgets/section_card.dart';

class EditableSection extends StatelessWidget {
  final String activityLevel;
  final String stressLevel;
  final TextEditingController weightController;
  final ValueChanged<String> onActivityChanged;
  final ValueChanged<String> onStressChanged;

  const EditableSection({
    super.key,
    required this.activityLevel,
    required this.stressLevel,
    required this.weightController,
    required this.onActivityChanged,
    required this.onStressChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: 'Lifestyle Habits',
      icon: Icons.edit_outlined,
      iconColor: Colors.blue,
      child: Column(
        children: [
          _editableItem(
            'Weight',
            '${weightController.text} kg',
            Icons.fitness_center_outlined,
            true,
            weightController,
            null,
          ),
          _editableItem(
            'Activity Level',
            activityLevel,
            Icons.directions_run_outlined,
            false,
            null,
            onActivityChanged,
          ),
          _editableItem(
            'Smoking',
            'No',
            Icons.smoke_free_outlined,
            false,
            null,
            null,
          ),
          _editableItem(
            'Stress Level',
            stressLevel,
            Icons.mood_outlined,
            false,
            null,
            onStressChanged,
          ),
        ],
      ),
    );
  }

  Widget _editableItem(
    String label,
    String value,
    IconData icon,
    bool isTextField,
    TextEditingController? controller,
    ValueChanged<String>? onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.blue, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                if (isTextField)
                  TextFormField(
                    controller: controller,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
                      ),
                      filled: true,
                      fillColor: Colors.grey.withOpacity(0.05),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    ),
                    keyboardType: TextInputType.number,
                  )
                else
                  GestureDetector(
                    onTap: () => _showEditDialog(label, value, onChanged!),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.withOpacity(0.3)),
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.grey.withOpacity(0.05),
                      ),
                      child: Row(
                        children: [
                          Expanded(child: Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500))),
                          const Icon(Icons.arrow_drop_down, size: 20, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showEditDialog(String label, String currentValue, ValueChanged<String> onChanged) {
    final options = label == 'Activity Level'
        ? ['Sedentary', 'Light', 'Moderate', 'Active', 'Very Active']
        : label == 'Stress Level'
            ? ['Low', 'Medium', 'High']
            : ['Yes', 'No'];

    showDialog<String>(
      context: navigatorKey.currentContext!,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.edit, color: Colors.blue),
            const SizedBox(width: 8),
            Text('Edit $label'),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: options.length,
            itemBuilder: (context, index) {
              final option = options[index];
              return RadioListTile<String>(
                title: Text(option),
                value: option,
                groupValue: currentValue,
                onChanged: (v) => Navigator.pop(context, v),
              );
            },
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ],
      ),
    ).then((value) {
      if (value != null) onChanged(value);
    });
  }
}

