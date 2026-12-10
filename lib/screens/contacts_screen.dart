import 'package:flutter/material.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key, required this.contacts});

  final List<String> contacts;

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  Future<void> _ouvrirFormulaire({int? index}) async {
    final formKey = GlobalKey<FormState>();
    var nom = index == null ? '' : widget.contacts[index];
    final modification = index != null;

    final nomValide = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          modification ? 'Modifier le contact' : 'Ajouter un contact',
        ),
        content: Form(
          key: formKey,
          child: TextFormField(
            initialValue: nom,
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
            child: Text(modification ? 'Enregistrer' : 'Ajouter'),
          ),
        ],
      ),
    );

    if (!mounted || nomValide == null) return;

    setState(() {
      if (index == null) {
        widget.contacts.add(nomValide);
      } else {
        widget.contacts[index] = nomValide;
      }
    });
  }

  Future<void> _supprimerContact(int index) async {
    final nom = widget.contacts[index];

    final confirme = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Supprimer le contact ?'),
        content: Text('Veux-tu supprimer $nom de tes contacts ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );

    if (!mounted || confirme != true) return;

    setState(() {
      widget.contacts.removeAt(index);
    });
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
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      tooltip: 'Modifier le contact',
                      onPressed: () => _ouvrirFormulaire(index: index),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: 'Supprimer le contact',
                      onPressed: () => _supprimerContact(index),
                    ),
                  ],
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _ouvrirFormulaire(),
        icon: const Icon(Icons.person_add),
        label: const Text('Ajouter un contact'),
      ),
    );
  }
}