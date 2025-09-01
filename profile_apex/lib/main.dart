import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ApexcifyTechnologys Profile',
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
      ),
      themeMode: ThemeMode.system,
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Page"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 40),
            // Profile Image
            Stack(
              alignment: Alignment.center,
              children: [
                const CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage(
                    'https://yt3.googleusercontent.com/jRzmDJRciSqQjFQJcXtlXHtNdnInSyN69ttOvadagBwjNQa3pK6DcjXniHZd2r9NxAMBFj88=s160-c-k-c0x00ffffff-no-rj',
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black, // background circle for visibility
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.edit, color: Colors.white, size: 20),
                      onPressed: () {
                        // edit action
                      },
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            // Name & Email
            const ListTile(
              title: Text(
                "Faiq Sohail Khan",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              subtitle: Text("faiqkhan@apexcify.com"),
              leading: Icon(Icons.person, size: 32),
            ),

            const SizedBox(height: 20),

            // Short Bio inside a container
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Bio",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold
                  ),
                  ),
                  const SizedBox(height: 8),
                  const Text("Creative UX Designer & Video Editor with a strong background in designing intuitive digital experiences and producing impactful visual content.",
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.normal
                    ),
                  ),
                ],
              )
            ),
          ],
        ),
      ),

      // Floating Action Button for edit
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Edit functionality not required
        },
        child: const Icon(Icons.edit),
      ),
    );
  }
}
