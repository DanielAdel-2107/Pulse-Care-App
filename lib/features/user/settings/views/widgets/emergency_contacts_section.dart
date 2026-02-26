import 'package:flutter/material.dart';
import 'package:pulse_care/features/user/profile/models/emergency_contact_model.dart';
import 'package:pulse_care/features/user/settings/views/widgets/emergency_contact_tile.dart';
import 'package:pulse_care/features/user/settings/views/widgets/section_card.dart';

class EmergencyContactsSection extends StatelessWidget {
  final List<EmergencyContact> contacts;

  const EmergencyContactsSection({super.key, required this.contacts});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: 'Emergency Contacts',
      icon: Icons.emergency_outlined,
      iconColor: Colors.red,
      child: Column(
        children: [
          ...contacts.map((contact) => EmergencyContactTile(contact: contact)),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            leading: const Icon(Icons.add, color: Colors.grey),
            title: const Text('Add Contact'),
            trailing: const Icon(Icons.arrow_forward_ios,
                size: 16, color: Colors.grey),
            onTap: () {}, // Add logic
          ),
        ],
      ),
    );
  }
}

