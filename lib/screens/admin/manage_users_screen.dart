import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnesladoled/providers/user_provider.dart';
import 'package:mobilnesladoled/screens/profile_screen.dart';

class ManageUsersScreen extends StatelessWidget {
  const ManageUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UserProvider>(context);
    final users = provider.users;
    return Scaffold(
      appBar: AppBar(title: const Text("Korisnici")),
      body: users.isEmpty
          ? const Center(child: Text("Još nema korisnika."))
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return SwitchListTile(
                  title: Text(user.userName),
                  subtitle: Text(
                    "${user.userEmail}\n${user.isActive ? 'Aktivan nalog' : 'Deaktiviran nalog'}",
                  ),
                  secondary: IconButton(
                    tooltip: "Izmeni korisnika",
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () {
                      editProfile(context, user);
                    },
                  ),
                  value: user.isActive,
                  onChanged: (value) {
                    provider.changeAccess(user, value);
                  },
                );
              },
            ),
    );
  }
}
