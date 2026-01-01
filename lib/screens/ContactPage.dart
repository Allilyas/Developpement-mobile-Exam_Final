import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  Future<void> _launchAction(String schema, String path) async {
    final Uri uri = Uri(scheme: schema, path: path);
    if (schema == 'https') {
      final Uri url = Uri.parse(path);
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        throw Exception('Impossible de lancer $path');
      }
    } else {
      if (!await launchUrl(uri)) {
        throw Exception('Impossible de lancer $uri');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // On utilise le même Layout que la HomePage
      body: Column(
        children: [
          // --- HEADER INCURVÉ ---
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(
                height: 180, // Un peu moins haut que la Home
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)], // Même dégradé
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
                          "Restons en contact",
                          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, fontFamily: "poppins"),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Une opportunité m'attends?",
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
                      child: const Icon(Icons.send_rounded, color: Colors.white, size: 40),
                    ),
                  ),
                ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
              ),
            ],
          ),

          // --- LISTE DES CONTACTS ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
              children: [
                Column(
                  children: [
                    _buildModernCard(Icons.phone_in_talk, "Téléphone", "+212 634 336 663", Colors.green, () => _launchAction('tel', '+212634336663')),
                    _buildModernCard(Icons.email_outlined, "Email", "alloukhilyas1@gmail.com", Colors.redAccent, () => _launchAction('mailto', 'alloukhilyas1@gmail.com')),
                    _buildModernCard(Icons.link, "LinkedIn", "linkedin.com/in/Allilyas", const Color(0xFF0077B5), () => _launchAction('https', 'https://linkedin.com')),
                    _buildModernCard(Icons.code, "GitHub", "github.com/Allilyas", const Color(0xFF333333), () => _launchAction('https', 'https://github.com/Allilyas')),
                    _buildModernCard(Icons.location_on_outlined, "Localisation", "Casablanca, Maroc", Colors.orange, () {}),
                  ]
                      .animate(interval: 100.ms)
                      .fade(duration: 500.ms)
                      .slideX(begin: 0.1, end: 0, curve: Curves.easeOutQuad),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Design
  Widget _buildModernCard(IconData icon, String title, String subtitle, Color color, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            child: Row(
              children: [
                // Icône avec fond coloré léger
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 20),
                // Textes
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: "poppins", fontSize: 15)),
                      const SizedBox(height: 2),
                      Text(subtitle, style: TextStyle(color: Colors.grey[600], fontFamily: "roboto", fontSize: 13)),
                    ],
                  ),
                ),
                // Petite flèche discrète
                Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey[300]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}