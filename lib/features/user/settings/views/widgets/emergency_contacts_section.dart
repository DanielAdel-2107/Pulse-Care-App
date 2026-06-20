import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/features/user/profile/models/emergency_contact_model.dart';
import 'package:pulse_care/features/user/settings/view_models/cubit/emergency_contacts_cubit.dart';
import 'package:pulse_care/features/user/settings/views/widgets/add_contact_dialog.dart';
import 'package:pulse_care/features/user/settings/views/widgets/emergency_contact_tile.dart';
import 'package:pulse_care/features/user/settings/views/widgets/section_card.dart';

class EmergencyContactsSection extends StatelessWidget {
  const EmergencyContactsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmergencyContactsCubit, EmergencyContactsState>(
      builder: (context, state) {
        final cubit = context.read<EmergencyContactsCubit>();
        final contacts = cubit.contacts;
        return SectionCard(
          title: 'Emergency Contacts',
          icon: Icons.emergency_outlined,
          iconColor: Colors.red,
          child: Column(
            children: [
              if (state is EmergencyContactsLoading)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                ...contacts.map((contact) => EmergencyContactTile(
                      contact: contact,
                      onEdit: () => _showEditDialog(context, cubit, contact),
                      onDelete: () =>
                          _confirmDelete(context, cubit, contact),
                    )),
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                leading: const Icon(Icons.add, color: Colors.grey),
                title: const Text('Add Contact'),
                trailing: const Icon(Icons.arrow_forward_ios,
                    size: 16, color: Colors.grey),
                onTap: () => _showAddDialog(context, cubit),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAddDialog(BuildContext context, EmergencyContactsCubit cubit) {
    showDialog(
      context: context,
      builder: (_) => const AddContactDialog(),
    ).then((result) {
      if (result != null) {
        cubit.addContact(
          name: result['name'],
          phone: result['phone'],
          relationship: result['relationship'],
        );
      }
    });
  }

  void _showEditDialog(
      BuildContext context, EmergencyContactsCubit cubit, EmergencyContact contact) {
    showDialog(
      context: context,
      builder: (_) => AddContactDialog(
        initialName: contact.name,
        initialPhone: contact.phone,
        initialRelationship: contact.relationship,
      ),
    ).then((result) {
      if (result != null) {
        cubit.updateContact(
          id: contact.id!,
          name: result['name'],
          phone: result['phone'],
          relationship: result['relationship'],
        );
      }
    });
  }

  void _confirmDelete(
      BuildContext context, EmergencyContactsCubit cubit, EmergencyContact contact) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.warning, color: Colors.red),
            SizedBox(width: 8),
            Text('Delete Contact'),
          ],
        ),
        content: Text('Are you sure you want to delete ${contact.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              cubit.deleteContact(contact.id!);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
