import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Même fond blanc que les autres pages
      body: Column(
        children: [
          // --- HEADER INCURVÉ (COPIE EXACTE DES AUTRES PAGES) ---
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(
                height: 200,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    // Le même Bleu Teal/Cyan que ContactPage et InfoPage
                    colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
              ),
              // Photo de profil
              Positioned(
                bottom: -60,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: CircleAvatar(
                    radius: 70,
                    backgroundColor: Colors.grey[200],
                    backgroundImage: const AssetImage("assets/images/ilyas_photo.png"), // Ton image
                  ),
                ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
              ),
            ],
          ),

          // --- CONTENU ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 70, left: 20, right: 20),
              children: [
                // 1. Identité
                Column(
                  children: [
                    const Text(
                      "ALLOUKH Ilyas",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: "poppins"),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Étudiant Ingénieur",
                      style: TextStyle(fontSize: 16, color: Colors.blueGrey[700], fontFamily: "poppins"),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.location_on, size: 16, color: Colors.grey),
                        SizedBox(width: 4),
                        Text("Casablanca, Maroc", style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ],
                ).animate().fade(delay: 300.ms).slideY(begin: 0.2, end: 0),

                const SizedBox(height: 40),

                // 2. À PROPOS
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _SectionHeader(title: "À PROPOS"),
                    const SizedBox(height: 15),
                    const Text(
                      "Etudiant en 2ème année cycle d'ingénieur informatique, je suis passionné par le développement et l'architecture logicielle. Je suis à la recherche d'une opportunité d'alternance pour appliquer mes compétences dans un environnement professionnel stimulant.",
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: Colors.black87,
                        fontFamily: "roboto",
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ).animate().fade(delay: 500.ms).slideX(begin: -0.1, end: 0),

                const SizedBox(height: 30),

                // 3. MES ATOUTS
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _SectionHeader(title: "MES ATOUTS"),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        // J'ai mis les icônes en Bleu pour matcher le Header
                        _buildAtoutIcon(Icons.rocket_launch_rounded, "Proactif"),
                        _buildAtoutIcon(Icons.groups_rounded, "Esprit d'équipe"),
                        _buildAtoutIcon(Icons.lightbulb_rounded, "Créatif"),
                      ],
                    ),
                  ],
                ).animate().fade(delay: 700.ms).slideY(begin: 0.2),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAtoutIcon(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: const Color(0xFF2193b0).withOpacity(0.1), // Même bleu que le header, mais transparent
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: const Color(0xFF2193b0), size: 30), // Icône couleur Header
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, fontFamily: "poppins"),
        ),
      ],
    );
  }
}

// Widget Titre harmonisé avec InfoPage et ContactPage
class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.blueAccent, // Couleur uniforme pour les titres
        letterSpacing: 1.2,
        fontFamily: "poppins",
      ),
    );
  }
}