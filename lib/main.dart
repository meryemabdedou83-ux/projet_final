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
  const Profil({required this.nom, required this.courriel});

  final String nom;
  final String courriel;
}

class AccueilScreen extends StatefulWidget {
  const AccueilScreen({super.key});

  @override
  State<AccueilScreen> createState() => _AccueilScreenState();
}

class _AccueilScreenState extends State<AccueilScreen> {
  final List<String> _contacts = [];

  Profil _profil = const Profil(
    nom: 'Abdedou meriem',
    courriel: 'meriemabdedou@gmail.com',
  );

  Future<void> _ouvrirProfil() async {
    final profilModifie = await Navigator.of(context).push<Profil>(
      MaterialPageRoute<Profil>(
        builder: (_) => ProfilScreen(profil: _profil),
      ),
    );

    if (!mounted || profilModifie == null) return;
    setState(() => _profil = profilModifie);
  }

  void _ouvrirContacts() {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => ContactsScreen(contacts: _contacts),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MyAccount')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Text(
                  'Bienvenue sur MyAccount',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 24),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.person_outline),
                    title: Text(_profil.nom),
                    subtitle: Text(_profil.courriel),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _ouvrirProfil,
                  child: const Text('Voir mon profil'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: _ouvrirContacts,
                  child: const Text('Mes contacts'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key, required this.profil});

  final Profil profil;

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _nom;
  late String _courriel;

  @override
  void initState() {
    super.initState();
    _nom = widget.profil.nom;
    _courriel = widget.profil.courriel;
  }

  void _enregistrer() {
    final formulaire = _formKey.currentState!;
    if (!formulaire.validate()) return;

    formulaire.save();
    Navigator.of(context).pop(
      Profil(nom: _nom, courriel: _courriel),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mon profil')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  TextFormField(
                    initialValue: _nom,
                    decoration: const InputDecoration(labelText: 'Nom'),
                    textInputAction: TextInputAction.next,
                    validator: (valeur) => (valeur ?? '').trim().isEmpty
                        ? 'Entre ton nom.'
                        : null,
                    onSaved: (valeur) => _nom = valeur!.trim(),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    initialValue: _courriel,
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
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Annuler'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}