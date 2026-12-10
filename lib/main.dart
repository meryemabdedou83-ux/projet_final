import 'package:flutter/material.dart';

import 'screens/contacts_screen.dart';

void main() => runApp(const MyAccountApp());

class MyAccountApp extends StatelessWidget {
  const MyAccountApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyAccount',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const AccueilScreen(),
    );
  }
}

class Profil {
  const Profil({
    required this.nom,
    required this.prenom,
    required this.courriel,
  });

  final String nom;
  final String prenom;
  final String courriel;

  String get nomComplet => '$prenom $nom';
}

class AccueilScreen extends StatefulWidget {
  const AccueilScreen({super.key});

  @override
  State<AccueilScreen> createState() => _AccueilScreenState();
}

class _AccueilScreenState extends State<AccueilScreen> {
  final List<String> _contacts = [];

  Profil _profil = const Profil(
    nom: 'Abdedou',
    prenom: 'Meriem',
    courriel: 'meriem@example.com',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MyAccount')),
      body: ContenuPage(
        enfants: [
          Text(
            'Bienvenue sur MyAccount',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.person_outline),
              title: Text(_profil.nomComplet),
              subtitle: Text(_profil.courriel),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (_) => ProfilScreen(
                    profil: _profil,
                    onProfilModifie: (profil) {
                      setState(() => _profil = profil);
                    },
                  ),
                ),
              );
            },
            child: const Text('Voir mon profil'),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () {
              Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (_) => ContactsScreen(contacts: _contacts),
                ),
              );
            },
            child: const Text('Mes contacts'),
          ),
        ],
      ),
    );
  }
}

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
    final profil = await Navigator.of(context).push<Profil>(
      MaterialPageRoute<Profil>(
        builder: (_) => ModifierProfilScreen(profil: _profil),
      ),
    );

    if (!mounted || profil == null) return;

    setState(() => _profil = profil);
    widget.onProfilModifie(profil);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mon profil')),
      body: ContenuPage(
        enfants: [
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

  String? _champObligatoire(String? valeur) {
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
        child: ContenuPage(
          enfants: [
            TextFormField(
              initialValue: widget.profil.nom,
              decoration: const InputDecoration(labelText: 'Nom'),
              validator: _champObligatoire,
              onSaved: (valeur) => _nom = valeur!.trim(),
            ),
            const SizedBox(height: 16),
            TextFormField(
              initialValue: widget.profil.prenom,
              decoration: const InputDecoration(labelText: 'Prénom'),
              validator: _champObligatoire,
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

class ContenuPage extends StatelessWidget {
  const ContenuPage({super.key, required this.enfants});

  final List<Widget> enfants;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: enfants,
          ),
        ),
      ),
    );
  }
}