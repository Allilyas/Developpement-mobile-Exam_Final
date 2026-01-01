import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(
                height: 180,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)],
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
                          "Mon Parcours",
                          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, fontFamily: "poppins"),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Formation & Certifications",
                          style: TextStyle(color: Colors.white70, fontSize: 14, fontFamily: "poppins"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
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
                      child: const Icon(Icons.school_rounded, color: Colors.white, size: 40),
                    ),
                  ),
                ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
              ),
            ],
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 20),
              children: [
                const _SectionHeader(title: "FORMATION"),
                const SizedBox(height: 15),
                Column(
                  children: [
                    _buildEducationItem("2025 - Présent", "Cycle d'Ingénieur", "Université Mundiapolis", true),
                    _buildEducationItem("2022 - 2025", "Licence Info. Appliquée", "Université Mundiapolis", false),
                  ].animate(interval: 100.ms).fade().slideY(begin: 0.2),
                ),

                const SizedBox(height: 30),

                const _SectionHeader(title: "CERTIFICATIONS"),
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.redAccent.withOpacity(0.3), width: 1),
                    boxShadow: [
                      BoxShadow(color: Colors.red.withOpacity(0.08), blurRadius: 15, offset: const Offset(0, 5)),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: Colors.red[50], shape: BoxShape.circle),
                        child: const Icon(Icons.security, color: Colors.red, size: 30),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text("Red Hat Certified", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, fontFamily: "poppins")),
                            SizedBox(height: 4),
                            Text("Enterprise Cybersecurity", style: TextStyle(color: Colors.redAccent, fontFamily: "roboto", fontWeight: FontWeight.w500)),
                          ],
                        ),
                      )
                    ],
                  ),
                ).animate(delay: 300.ms).fade().scale(),

                const SizedBox(height: 30),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          _SectionHeader(title: "LANGUES"),
                          SizedBox(height: 10),
                          _SkillChip("Français (Courant)"),
                          _SkillChip("Anglais (Technique)"),
                          _SkillChip("Arabe (Maternelle)"),
                        ],
                      ).animate(delay: 400.ms).slideX(begin: -0.2),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          _SectionHeader(title: "COMPÉTENCES"),
                          SizedBox(height: 10),
                          _SkillChip("Discipline"),
                          _SkillChip("Gestion Risques"),
                          _SkillChip("Travail d'équipe"),
                        ],
                      ).animate(delay: 500.ms).slideX(begin: 0.2),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationItem(String year, String title, String school, bool isCurrent) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isCurrent ? Border.all(color: Colors.blueAccent.withOpacity(0.5)) : Border.all(color: Colors.transparent),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.08), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: isCurrent ? Colors.blueAccent : Colors.grey[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              year.replaceAll(" - ", "\n"),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                color: isCurrent ? Colors.white : Colors.black54,
                fontWeight: FontWeight.bold,
                fontFamily: "poppins",
              ),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, fontFamily: "poppins")),
                const SizedBox(height: 4),
                Text(school, style: TextStyle(color: Colors.grey[600], fontSize: 13, fontFamily: "roboto")),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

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
        color: Colors.blueAccent,
        letterSpacing: 1.2,
        fontFamily: "poppins",
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  final String label;
  const _SkillChip(this.label);
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87),
        textAlign: TextAlign.center,
      ),
    );
  }
}