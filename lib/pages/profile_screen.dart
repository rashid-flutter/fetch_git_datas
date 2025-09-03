import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final Map<String, dynamic> user;
  const ProfileScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (user['avatar_url'] != null)
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(user['avatar_url']),
                ),
              ),
            const SizedBox(height: 16),
            if (user['name'] != null)
              Text(
                user['name'],
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            if (user['login'] != null)
              Text(
                '@${user['login']}',
                style: const TextStyle(fontSize: 18, color: Colors.grey),
              ),
            const SizedBox(height: 16),
            if (user['bio'] != null)
              Text(user['bio'], style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            Row(
              children: [
                if (user['public_repos'] != null)
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          'Repositories',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text('${user['public_repos']}'),
                      ],
                    ),
                  ),
                if (user['followers'] != null)
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          'Followers',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text('${user['followers']}'),
                      ],
                    ),
                  ),
                if (user['following'] != null)
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          'Following',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text('${user['following']}'),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
