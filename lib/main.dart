import 'package:flutter/material.dart';

void main() {
  runApp(const PrayerandSharingApp());
}

class PrayerandSharingApp extends StatelessWidget {
  const PrayerandSharingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Prayer and Sharing App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Those are the functionality for the 3 Icons at the top of the app
        title: const Text("Prayer and Sharing", style: TextStyle(fontWeight: FontWeight.w300)),
        centerTitle: false,
        actions: [
          // 1. PRAYER TOPICS
          IconButton(
            icon: const Icon(Icons.grid_view_rounded, size: 22),
            tooltip: 'Topics',
            onPressed: () {},
          ),

          // 2. SEARCH
          IconButton(
            icon: const Icon(Icons.search_rounded, size: 22),
            tooltip: 'Search',
            onPressed: () {},
          ),

          // 3. SAVED
          IconButton(
            icon: const Icon(Icons.bookmark_outline_rounded, size: 22),
            tooltip: 'Saved',
            onPressed: () {},
          ),

          // 4. NOTIFICATIONS (With small badge)
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none_rounded, size: 24),
                tooltip: 'Notifications',
                onPressed: () {},
              ),
              // Small orange dot for new alerts
              Positioned(
                right: 14,
                top: 14,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: Colors.orange,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 4), // Small padding at the very end
        ],
      ),
      // --- HAMBURGER MENU (DRAWER) ---
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.teal.shade50),
              currentAccountPicture: const CircleAvatar(
                backgroundImage: NetworkImage('https://www.ussoccer.com/players/m/alex-morgan'),
              ),
              accountName: const Text("Alex Rivera", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              accountEmail: const Text("alex@faithapp.com", style: TextStyle(color: Colors.black54)),
            ),
            ListTile(leading: const Icon(Icons.settings), title: const Text("Settings"), onTap: () {}),
            ListTile(leading: const Icon(Icons.gavel), title: const Text("Rules"), onTap: () {}),
            ListTile(leading: const Icon(Icons.info_outline), title: const Text("About"), onTap: () {}),
            ListTile(leading: const Icon(Icons.contact_support), title: const Text("Contact"), onTap: () {}),

            const Spacer(), // Pushes the logout button to the bottom
            const Divider(),
            ListTile(
                leading: const Icon(Icons.logout, color: Colors.redAccent),
                title: const Text("Log Out", style: TextStyle(color: Colors.redAccent)),
                onTap: () {}
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text("Today's Focus", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ),

            // --- THE VERSE IMAGE ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:25),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.network(
                  'https://media.beehiiv.com/cdn-cgi/image/fit=scale-down,format=auto,onerror=redirect,quality=80/uploads/asset/file/c153897b-0e06-4dc0-8959-fc8614d73029/Come_to_me__all_you_who_are_weary_and_burdened__and_I_will_give_you_rest._-_2024-05-06T111218.153.jpg?t=1714986768',
                  height: 900,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  // Error handling for the image
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 900,
                    color: Colors.teal.shade100,
                    child: const Icon(Icons.broken_image),
                  ),
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.all(20),
              child: Text("Top Prayers", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ),

            // --- PRAYER FEED WITH REACTIONS ---
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 6,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=$index'),
                        ),
                        title: const Text("Faith Community", style: TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: const Text("Shared a prayer"),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text("May we all find peace and strength in our journey today. Sending love to everyone in this space."),
                      ),
                      // THE SOCIAL BAR
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            TextButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.front_hand, size: 18, color: Colors.teal),
                              label: const Text("12 Amen"),
                            ),
                            TextButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.mode_comment_outlined, size: 18, color: Colors.blueGrey),
                              label: const Text("5 Comments"),
                            ),
                            TextButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.share, size: 18, color: Colors.blueGrey),
                              label: const Text("9 Share"),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.teal.shade200,
        child: const Icon(Icons.add),
      ),
    );
  }
}