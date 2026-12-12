import 'package:flutter/material.dart';

import '../models/profil.dart';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({
    super.key,
    required this.profil,
    required this.onProfilModifie,
  });

  final Profil profil;
  final ValueChanged<Profil> onProfilModifie;

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  late Profil _profil;

  @override
  void initState() {
    super.initState();
    _profil = widget.profil;
  }

  Future<void> _modifierProfil() async {
    final profilModifie = await Navigator.of(context).push<Profil>(
      MaterialPageRoute<Profil>(
        builder: (_) => ModifierProfilScreen(profil: _profil),
      ),
    );

    if (!mounted || profilModifie == null) return;

    setState(() => _profil = profilModifie);
    widget.onProfilModifie(profilModifie);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mon profil')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          ListTile(title: const Text('Nom'), subtitle: Text(_profil.nom)),
          ListTile(
            title: const Text('Prénom'),
            subtitle: Text(_profil.prenom),
          ),
          ListTile(
            title: const Text('Courriel'),
            subtitle: Text(_profil.courriel),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _modifierProfil,
            child: const Text('Modifier mon profil'),
          ),
        ],
      ),
    );
  }
}

class ModifierProfilScreen extends StatefulWidget {
  const ModifierProfilScreen({super.key, required this.profil});

  final Profil profil;

  @override
  State<ModifierProfilScreen> createState() => _ModifierProfilScreenState();
}

class _ModifierProfilScreenState extends State<ModifierProfilScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _nom;
  late String _prenom;
  late String _courriel;

  String? _obligatoire(String? valeur) {
    return (valeur ?? '').trim().isEmpty ? 'Ce champ est obligatoire.' : null;
  }

  void _enregistrer() {
    final formulaire = _formKey.currentState!;
    if (!formulaire.validate()) return;
    formulaire.save();

    Navigator.of(context).pop(
      Profil(nom: _nom, prenom: _prenom, courriel: _courriel),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modifier le profil')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            TextFormField(
              initialValue: widget.profil.nom,
              decoration: const InputDecoration(labelText: 'Nom'),
              validator: _obligatoire,
              onSaved: (valeur) => _nom = valeur!.trim(),
            ),
            const SizedBox(height: 16),
            TextFormField(
              initialValue: widget.profil.prenom,
              decoration: const InputDecoration(labelText: 'Prénom'),
              validator: _obligatoire,
              onSaved: (valeur) => _prenom = valeur!.trim(),
            ),
            const SizedBox(height: 16),
            TextFormField(
              initialValue: widget.profil.courriel,
              decoration: const InputDecoration(labelText: 'Courriel'),
              keyboardType: TextInputType.emailAddress,
              validator: (valeur) {
                final courriel = (valeur ?? '').trim();
                final format = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
                return format.hasMatch(courriel)
                    ? null
                    : 'Entre un courriel valide.';
              },
              onSaved: (valeur) => _courriel = valeur!.trim(),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _enregistrer,
              child: const Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}