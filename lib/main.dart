import 'package:flutter/material.dart';

// -----------------------------------------------------------------------------
// 1. POINT D'ENTRÉE ET STRUCTURE DE L'APPLICATION
// -----------------------------------------------------------------------------

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Configure le thème de base de l'application
      theme: ThemeData(
        // Utilise le Material 3 Design
        useMaterial3: true,
        // Définit la couleur principale de l'application (ici, un bleu doux)
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
      ),
      debugShowCheckedModeBanner: false,
      // La page d'accueil de l'application est notre carte de profil
      home: const UserProfileScreen(),
    );
  }
}

// -----------------------------------------------------------------------------
// 2. WIDGET DE L'ÉCRAN PRINCIPAL
// -----------------------------------------------------------------------------

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold fournit la structure de base de la page (barre, corps, etc.)
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Utilisateur'),
        backgroundColor: Colors.white,
        elevation: 0, // Enlève l'ombre sous l'AppBar
      ),
      // SingleChildScrollView permet au contenu de défiler si l'écran est trop petit
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            // Étire les enfants pour qu'ils prennent toute la largeur
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // SECTION 1 : EN-TÊTE ET BOUTONS
              _ProfileHeader(),
              SizedBox(height: 20),
              
              // SECTION 2 : STATISTIQUES ET BARRE DE PROGRESSION
              // _StatsSection(),
              
              Divider(height: 30, thickness: 1, color: Colors.grey),
              
              // SECTION 3 : DÉTAILS DE CONTACT
              _DetailsSection(),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 3. WIDGETS CONSTITUANTS (SÉPARÉS POUR PLUS DE CLARTÉ)
// -----------------------------------------------------------------------------

// Widget pour la Section d'En-tête (Photo, Nom, Bouton EDIT)
class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    // Row aligne les widgets horizontalement (Photo et Détails)
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // Photo de Profil et Bouton "Update"
        Stack(
          alignment: Alignment.topRight,
          children: [
            const CircleAvatar(
              radius: 60,
              // URL d'image temporaire pour la démo
              backgroundImage: AssetImage('images/gl.jpeg'),
            ),
            // Bouton "Update"
            Positioned(
              top: -5,
              right: -5,
              child: InkWell(
                onTap: () {
                  // Action pour la mise à jour de l'image
                },
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Text(
                    'Update',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 20),

        // Nom, Localisation et Bouton Edit
        Expanded(
          // Expanded permet à cette colonne de prendre l'espace restant
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Nov Novak',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Action du bouton EDIT
                    },
                    icon: const Icon(Icons.edit, size: 16),
                    label: const Text('EDIT'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal, 
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    ),
                  ),
                ],
              ),
              const Text(
                'Kamina City, Littner ',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// // Widget pour la Section des Statistiques (Barre de Rating et Texte)
// class _StatsSection extends StatelessWidget {
//   const _StatsSection();

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Barre de Progression (simulée avec un Row de Containers)
//         Row(
//           children: List.generate(
//             10,
//             (index) => Expanded(
//               child: Container(
//                 height: 5,
//                 margin: const EdgeInsets.only(right: 4),
//                 decoration: BoxDecoration(
//                   // Colore les 5 premiers segments en vert (pour 53%)
//                   color: index < 5 ? Colors.lightGreen : Colors.grey[300],
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 15),
        
//         // Détails du Rating et de l'Activité
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: <Widget>[
//             // Rating
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: const [
//                 Text(
//                   'YOUR RATING',
//                   style: TextStyle(color: Colors.grey, fontSize: 12),
//                 ),
//                 Text(
//                   '53%',
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//               ],
//             ),
//             // Activity
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: const [
//                 Text(
//                   'ACTIVITY',
//                   style: TextStyle(color: Colors.grey, fontSize: 12),
//                 ),
//                 Text(
//                   '90%',
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// Widget pour la Section Détails de Contact
class _DetailsSection extends StatelessWidget {
  const _DetailsSection();

  // Fonction d'aide pour créer chaque ligne de détail (Email, City, etc.)
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          // Étiquette (Label)
          SizedBox(
            width: 100, // Largeur fixe pour aligner les étiquettes
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ),
          // Valeur
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Column pour empiler les lignes de détails
    return Column(
      children: [
        _buildDetailRow('Email', 'Simon@gmail.com'),
        _buildDetailRow('City', 'Kamina City'),
        _buildDetailRow('State', 'Littner '),
        _buildDetailRow('Country', 'Tengen Toppa'),
        _buildDetailRow('Phone', '+243 999 888 777'),
      ],
    );
  }
}