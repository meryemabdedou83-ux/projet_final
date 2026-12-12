import 'package:flutter/material.dart';

import '../models/profil.dart';
import 'contacts_screen.dart';
import 'profil_screen.dart';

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
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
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
        ),
      ),
    );
  }
}