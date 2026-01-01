import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ProjectPage extends StatelessWidget {
  const ProjectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // --- HEADER INCURVÉ (Identique Accueil/Contact/Info) ---
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(
                height: 180,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)], // Même bleu
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
                child: SafeArea(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text(
                          "Mes Projets & Stages",
                          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, fontFamily: "poppins"),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Expériences Professionnelles",
                          style: TextStyle(color: Colors.white70, fontSize: 14, fontFamily: "poppins"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // --- ICÔNE FLOTTANTE ---
              Positioned(
                bottom: -40,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)]),
                      ),
                      child: const Icon(Icons.work_history_rounded, color: Colors.white, size: 35),
                    ),
                  ),
                ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
              ),
            ],
          ),

          // --- LISTE DES 3 PROJETS ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 20),
              children: [
                // PROJET 1
                _buildProjectCard(
                  "Stage Projet Fin d'Etudes | 2025",
                  "WANA CORPORATE",
                  "Etude et mise en service d'une solution Pentesting avec Metasploit.",
                  Colors.redAccent, // Rouge pour le Pentesting/Sécurité
                ),

                // PROJET 2
                _buildProjectCard(
                  "Stage d'observation | 2024",
                  "WANA CORPORATE",
                  "Etude et mise en service d'une solution de scripting pour la sauvegarde et l'extraction des erreurs avec Python.",
                  Colors.blueAccent, // Bleu pour le dev/scripting
                ),

                // PROJET 3
                _buildProjectCard(
                  "Stage d'observation | 2023",
                  "WANA CORPORATE",
                  "Observation du milieu professionnel et prise de connaissance des infrastructures réseaux.",
                  Colors.orangeAccent, // Orange pour l'observation
                ),
              ]
                  .animate(interval: 100.ms) // Animation en cascade
                  .fade(duration: 500.ms)
                  .slideY(begin: 0.2, end: 0, curve: Curves.easeOutQuad),
            ),
          ),
        ],
      ),
    );
  }

  // Widget personnalisé pour afficher une carte de projet propre
  Widget _buildProjectCard(String title, String company, String description, Color badgeColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        // Ombre douce
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ligne du haut : Badge couleur + Entreprise
            Row(
              children: [
                Container(
                  height: 12,
                  width: 12,
                  decoration: BoxDecoration(color: badgeColor, shape: BoxShape.circle),
                ),
                const SizedBox(width: 10),
                Text(
                  company,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    fontFamily: "poppins",
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Titre du stage
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: "poppins",
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 10),

            // Description
            Text(
              description,
              style: const TextStyle(
                fontSize: 13,
                height: 1.5,
                color: Colors.black54,
                fontFamily: "roboto",
              ),
            ),
          ],
        ),
      ),
    );
  }
}