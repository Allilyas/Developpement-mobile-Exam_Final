import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  final Function(int) onTapIndex;

  const MyDrawer({super.key, required this.onTapIndex});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            currentAccountPicture: Container(
              decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
              padding: const EdgeInsets.all(2),
              child: const CircleAvatar(
                backgroundImage: AssetImage("assets/images/ilyas_photo.png"),
                backgroundColor: Colors.white,
              ),
            ),
            accountName: const Text(
              "Alloukh Ilyas",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, fontFamily: "poppins"),
            ),
            accountEmail: const Text(
              "Étudiant en cycle d'ingénieurs",
              style: TextStyle(fontFamily: "poppins"),
            ),
          ),

          _buildDrawerItem(Icons.person_rounded, "Accueil", 0, context),
          _buildDrawerItem(Icons.alternate_email_rounded, "Contact", 1, context),
          _buildDrawerItem(Icons.school_rounded, "Mon Parcours", 2, context),
          _buildDrawerItem(Icons.work_rounded, "Mes Projets", 3, context),

          const Spacer(),

          const Divider(),
          ListTile(
            leading: const Icon(Icons.exit_to_app_rounded, color: Colors.redAccent),
            title: const Text("Quitter", style: TextStyle(color: Colors.redAccent, fontFamily: "poppins")),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, int index, BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF2193b0), size: 28),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w500, fontFamily: "poppins", fontSize: 15),
      ),
      onTap: () {
        onTapIndex(index);
        Navigator.pop(context);
      },
    );
  }
}