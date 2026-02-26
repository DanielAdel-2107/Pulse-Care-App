import 'package:flutter/material.dart';
import 'package:pulse_care/features/user/profile/models/emergency_contact_model.dart';

class EmergencyContactTile extends StatelessWidget {
  final EmergencyContact contact;

  const EmergencyContactTile({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      leading: CircleAvatar(
        backgroundColor: Colors.red.withOpacity(0.1),
        child: Text(
          contact.name[0],
          style:
              const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
      ),
      title: Text(contact.name,
          style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(contact.phone),
      trailing: IconButton(
        icon: const Icon(Icons.edit, color: Colors.red),
        onPressed: () {},
      ),
    );
  }
}
