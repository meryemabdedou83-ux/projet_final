import 'package:flutter/material.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key, required this.contacts});

  final List<String> contacts;

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  Future<void> _ajouterContact() async {
    final nom = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        builder: (_) => const FormulaireContactScreen(
          titre: 'Ajouter un contact',
          bouton: 'Ajouter',
        ),
      ),
    );

    if (!mounted || nom == null) return;
    setState(() => widget.contacts.add(nom));
  }

  void _ouvrirContact(int index) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => DetailContactScreen(
          nom: widget.contacts[index],
          onModifier: (nom) {
            setState(() => widget.contacts[index] = nom);
          },
          onSupprimer: () {
            setState(() => widget.contacts.removeAt(index));
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes contacts')),
      body: widget.contacts.isEmpty
          ? const Center(child: Text('Aucun contact pour le moment.'))
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 88),
              itemCount: widget.contacts.length,
              itemBuilder: (context, index) => ListTile(
                leading: const Icon(Icons.person_outline),
                title: Text(widget.contacts[index]),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _ouvrirContact(index),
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

class DetailContactScreen extends StatefulWidget {
  const DetailContactScreen({
    super.key,
    required this.nom,
    required this.onModifier,
    required this.onSupprimer,
  });

  final String nom;
  final ValueChanged<String> onModifier;
  final VoidCallback onSupprimer;

  @override
  State<DetailContactScreen> createState() => _DetailContactScreenState();
}

class _DetailContactScreenState extends State<DetailContactScreen> {
  late String _nom;

  @override
  void initState() {
    super.initState();
    _nom = widget.nom;
  }

  Future<void> _modifierContact() async {
    final nomModifie = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        builder: (_) => FormulaireContactScreen(
          titre: 'Modifier le contact',
          bouton: 'Enregistrer',
          nomInitial: _nom,
        ),
      ),
    );

    if (!mounted || nomModifie == null) return;
    setState(() => _nom = nomModifie);
    widget.onModifier(nomModifie);
  }

  Future<void> _supprimerContact() async {
    final confirme = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Supprimer le contact ?'),
        content: Text('Veux-tu supprimer $_nom de tes contacts ?'),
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
    widget.onSupprimer();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Détail du contact')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: Text(_nom),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _modifierContact,
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Modifier'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _supprimerContact,
            icon: const Icon(Icons.delete_outline),
            label: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }
}

class FormulaireContactScreen extends StatefulWidget {
  const FormulaireContactScreen({
    super.key,
    required this.titre,
    required this.bouton,
    this.nomInitial = '',
  });

  final String titre;
  final String bouton;
  final String nomInitial;

  @override
  State<FormulaireContactScreen> createState() =>
      _FormulaireContactScreenState();
}

class _FormulaireContactScreenState extends State<FormulaireContactScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _nom;

  void _enregistrer() {
    final formulaire = _formKey.currentState!;
    if (!formulaire.validate()) return;

    formulaire.save();
    Navigator.of(context).pop(_nom);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.titre)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            TextFormField(
              initialValue: widget.nomInitial,
              decoration: const InputDecoration(labelText: 'Nom du contact'),
              textCapitalization: TextCapitalization.words,
              validator: (valeur) => (valeur ?? '').trim().isEmpty
                  ? 'Entre le nom du contact.'
                  : null,
              onSaved: (valeur) => _nom = valeur!.trim(),
              onFieldSubmitted: (_) => _enregistrer(),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _enregistrer,
              child: Text(widget.bouton),
            ),
          ],
        ),
      ),
    );
  }
}