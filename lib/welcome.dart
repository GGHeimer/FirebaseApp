import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class WelcomeMessage extends StatelessWidget {
  const WelcomeMessage({super.key});

  @override
  Widget build(BuildContext context) {
    final docRef = FirebaseFirestore.instance.collection('config').doc('welcome');
    final textTheme = Theme.of(context).textTheme;

    return StreamBuilder<DocumentSnapshot>(
      stream: docRef.snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // Centralizando o indicador de carregamento
          return const Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || !snapshot.data!.exists) {
          // Usando um texto de fallback mais estilizado
          return Center(
            child: Text(
              "Bem-vindo!",
              style: textTheme.headlineMedium,
            ),
          );
        }

        final data = snapshot.data!.data() as Map<String, dynamic>;
        final welcomeText = data['text'] ?? 'Bem-vindo!';

        // Layout aprimorado com Padding e Column
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                welcomeText,
                textAlign: TextAlign.center,
                // Usando um estilo de texto mais impactante do tema
                style: textTheme.displaySmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "Estamos felizes em ter você aqui.",
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge,
              ),
            ],
          ),
        );
      },
    );
  }
}
