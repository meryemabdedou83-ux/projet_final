import 'package:flutter/material.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key, required this.contacts});

  final List<String> contacts;

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  Future<void> _ajouterContact() async {
    final formKey = GlobalKey<FormState>();
    var nom = '';

    final nouveauContact = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Ajouter un contact'),
        content: Form(
          key: formKey,
          child: TextFormField(
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Nom'),
            onChanged: (valeur) => nom = valeur.trim(),
            validator: (valeur) => (valeur ?? '').trim().isEmpty
                ? 'Entre le nom du contact.'
                : null,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.of(dialogContext).pop(nom);
              }
            },
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );

    if (!mounted || nouveauContact == null) return;
    setState(() => widget.contacts.add(nouveauContact));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes contacts')),
      body: widget.contacts.isEmpty
          ? const Center(child: Text('Aucun contact pour le moment.'))
          : ListView.builder(
              itemCount: widget.contacts.length,
              itemBuilder: (context, index) => ListTile(
                leading: const Icon(Icons.person_outline),
                title: Text(widget.contacts[index]),
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _ajouterContact,
        icon: const Icon(Icons.person_add),
        label: const Text('Ajouter un contact'),
      ),
    );
  }
}