import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const SocialApp());
}

// ---------------- DATA MODELS ----------------

class PostData {
  final String username;
  final String avatarUrl;
  final String postImage;
  final String location;
  final String caption;
  final String likes;

  PostData({
    required this.username,
    required this.avatarUrl,
    required this.postImage,
    required this.location,
    required this.caption,
    required this.likes,
  });
}

class StoryData {
  final String username;
  final String avatarUrl;

  StoryData({required this.username, required this.avatarUrl});
}

class ReelData {
  final String username;
  final String avatarUrl;
  final String videoUrl;
  final String caption;
  final String likes;

  ReelData({
    required this.username,
    required this.avatarUrl,
    required this.videoUrl,
    required this.caption,
    required this.likes,
  });
}

// ---------------- MAIN APP ----------------

class SocialApp extends StatelessWidget {
  const SocialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Paguiatagram',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      home: const RootScreen(),
    );
  }
}

// ---------------- ROOT NAVIGATION ----------------

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const SearchScreen(),
    const SizedBox(),
    const ReelsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    bool isReels = _currentIndex == 3;
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isReels ? Colors.black : Colors.white,
          border: Border(top: BorderSide(color: isReels ? Colors.white12 : Colors.grey.shade200, width: 0.5)),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _currentIndex,
          backgroundColor: isReels ? Colors.black : Colors.white,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          selectedItemColor: isReels ? Colors.white : Colors.black,
          unselectedItemColor: Colors.grey,
          iconSize: 28,
          onTap: (index) async {
            if (index == 2) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CreatePostScreen(), fullscreenDialog: true),
              );
            } else {
              setState(() => _currentIndex = index);
            }
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
            BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: "Add"),
            BottomNavigationBarItem(icon: Icon(Icons.video_library_outlined), label: "Reels"),
            BottomNavigationBarItem(icon: Icon(Icons.person_pin), label: "Profile"),
          ],
        ),
      ),
    );
  }
}

// ---------------- HOME SCREEN ----------------

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final List<PostData> mockPosts = [
    PostData(
      username: "alex_explorer",
      avatarUrl: "https://i.pravatar.cc/150?u=1",
      postImage: "https://picsum.photos/id/10/600/600",
      location: "Yosemite National Park",
      caption: "The views here are absolutely breathtaking! 🏔️",
      likes: "1,245",
    ),
    PostData(
      username: "coding_with_paguia",
      avatarUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR6L03NAnK5X3S1-S0S2Yl1I-TPr-Y22iB2_A&s",
      postImage: "https://picsum.photos/id/2/600/600",
      location: "Manila, Philippines",
      caption: "Paguiatagram is officially live! 🚀💻 #flutter",
      likes: "5,892",
    ),
    PostData(
      username: "chef_marina",
      avatarUrl: "https://i.pravatar.cc/150?u=3",
      postImage: "https://picsum.photos/id/42/600/600",
      location: "Paris, France",
      caption: "Found the perfect croissant today! 🥐☕",
      likes: "2,103",
    ),
    PostData(
      username: "urban_sketches",
      avatarUrl: "https://i.pravatar.cc/150?u=12",
      postImage: "https://picsum.photos/id/103/600/600",
      location: "New York City",
      caption: "The city that never sleeps. 🌆 #NYC",
      likes: "3,450",
    ),
    PostData(
      username: "fitness_sarah",
      avatarUrl: "https://i.pravatar.cc/150?u=25",
      postImage: "https://picsum.photos/id/1067/600/600",
      location: "Gold's Gym",
      caption: "No excuses. Morning workout done! 💪🔥",
      likes: "982",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Paguiatagram',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: -1),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.favorite_border, size: 26), onPressed: () {}),
          IconButton(icon: const Icon(Icons.messenger_outline, size: 26), onPressed: () {}),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: StoriesBar()),
          const SliverToBoxAdapter(child: Divider(height: 1, thickness: 0.1)),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) => PostCard(data: mockPosts[index]),
              childCount: mockPosts.length,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- SEARCH SCREEN ----------------

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(10),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: "Search",
              hintStyle: TextStyle(color: Colors.grey),
              prefixIcon: Icon(Icons.search, color: Colors.grey),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 8),
            ),
          ),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(1),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 1,
          mainAxisSpacing: 1,
        ),
        itemCount: 21,
        itemBuilder: (context, index) {
          return Image.network(
            "https://picsum.photos/id/${index + 50}/300/300",
            fit: BoxFit.cover,
          );
        },
      ),
    );
  }
}

// ---------------- PROFILE SCREEN ----------------

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("coding_with_paguia", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.add_box_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 45,
                    backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR6L03NAnK5X3S1-S0S2Yl1I-TPr-Y22iB2_A&s"),
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatColumn("12", "Posts"),
                        _buildStatColumn("1.5k", "Followers"),
                        _buildStatColumn("342", "Following"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Christian Paguia", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("Software Developer | Flutter Enthusiast"),
                  Text("📍 Manila, Philippines", style: TextStyle(color: Colors.blue)),
                ],
              ),
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[200],
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {},
                      child: const Text("Edit Profile", style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[200],
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {},
                      child: const Text("Share Profile", style: TextStyle(color: Colors.black)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                padding: const EdgeInsets.only(left: 16),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 15),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade300)),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.grey[200],
                            child: const Icon(Icons.star, color: Colors.grey),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text("Day $index", style: const TextStyle(fontSize: 11)),
                      ],
                    ),
                  );
                },
              ),
            ),
            const Divider(thickness: 1, height: 1),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(icon: Icon(Icons.grid_on), onPressed: null),
                IconButton(icon: Icon(Icons.video_library_outlined), onPressed: null),
                IconButton(icon: Icon(Icons.person_pin_outlined), onPressed: null),
              ],
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 12,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 1,
                mainAxisSpacing: 1,
              ),
              itemBuilder: (context, index) {
                return Image.network(
                  "https://picsum.photos/id/${index + 10}/300/300",
                  fit: BoxFit.cover,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(String count, String label) {
    return Column(
      children: [
        Text(count, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

// ---------------- STORIES BAR ----------------

class StoriesBar extends StatelessWidget {
  const StoriesBar({super.key});

  // Updated mockStories with unique, high-quality profile pictures
  static final List<StoryData> mockStories = [
    StoryData(
        username: "Your story",
        avatarUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR6L03NAnK5X3S1-S0S2Yl1I-TPr-Y22iB2_A&s"
    ),
    StoryData(username: "nature.hub", avatarUrl: "https://i.pravatar.cc/150?u=41"),
    StoryData(username: "travel_bug", avatarUrl: "https://i.pravatar.cc/150?u=52"),
    StoryData(username: "fitness_pro", avatarUrl: "https://i.pravatar.cc/150?u=63"),
    StoryData(username: "daily_art", avatarUrl: "https://i.pravatar.cc/150?u=74"),
    StoryData(username: "foodie_fan", avatarUrl: "https://i.pravatar.cc/150?u=85"),
    StoryData(username: "tech_guru", avatarUrl: "https://i.pravatar.cc/150?u=96"),
    StoryData(username: "music_vibes", avatarUrl: "https://i.pravatar.cc/150?u=100"),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: mockStories.length,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemBuilder: (context, index) {
          final story = mockStories[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(2.5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    // Apply the Instagram-style gradient to all except "Your story"
                    gradient: index == 0 ? null : const LinearGradient(
                        colors: [Colors.yellow, Colors.orange, Colors.red, Colors.purple]
                    ),
                    color: index == 0 ? Colors.transparent : null,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(story.avatarUrl)
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(story.username, style: const TextStyle(fontSize: 11)),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ---------------- REELS SCREEN (VIDEO) ----------------

class ReelsScreen extends StatelessWidget {
  const ReelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: 3,
        itemBuilder: (context, index) {
          return ReelVideoItem(index: index);
        },
      ),
    );
  }
}

class ReelVideoItem extends StatefulWidget {
  final int index;
  const ReelVideoItem({super.key, required this.index});

  @override
  State<ReelVideoItem> createState() => _ReelVideoItemState();
}

class _ReelVideoItemState extends State<ReelVideoItem> {
  late VideoPlayerController _controller;
  final List<String> videoUrls = [
    "https://assets.mixkit.co/videos/preview/mixkit-tree-with-yellow-flowers-1173-large.mp4",
    "https://assets.mixkit.co/videos/preview/mixkit-pantry-with-many-herbs-and-spices-41005-large.mp4",
    "https://assets.mixkit.co/videos/preview/mixkit-waves-in-the-water-1164-large.mp4",
  ];

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(videoUrls[widget.index % videoUrls.length]))
      ..initialize().then((_) {
        setState(() {});
        _controller.setLooping(true);
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        _controller.value.isInitialized
            ? FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
            width: _controller.value.size.width,
            height: _controller.value.size.height,
            child: VideoPlayer(_controller),
          ),
        )
            : const Center(child: CircularProgressIndicator(color: Colors.white)),
        Container(color: Colors.black.withOpacity(0.2)),
        Positioned(
          left: 15, bottom: 30,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("user_reel_${widget.index}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              const Text("Checking out the new Paguiatagram Reels! 🎥", style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
        Positioned(
          right: 15, bottom: 100,
          child: Column(
            children: [
              const Icon(Icons.favorite_border, color: Colors.white, size: 35),
              const Text("1.2k", style: TextStyle(color: Colors.white)),
              const SizedBox(height: 20),
              const Icon(Icons.chat_bubble_outline, color: Colors.white, size: 35),
              const Text("84", style: TextStyle(color: Colors.white)),
            ],
          ),
        )
      ],
    );
  }
}

// ---------------- UI COMPONENTS ----------------

class PostCard extends StatelessWidget {
  final PostData data;
  const PostCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ListTile(
        leading: CircleAvatar(radius: 16, backgroundImage: NetworkImage(data.avatarUrl)),
        title: Text(data.username, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(data.location, style: const TextStyle(fontSize: 11)),
        trailing: const Icon(Icons.more_horiz),
      ),
      Image.network(data.postImage, fit: BoxFit.cover, width: double.infinity, height: 400),
      const Padding(
        padding: EdgeInsets.all(8.0),
        child: Row(children: [
          Icon(Icons.favorite_border, size: 28),
          SizedBox(width: 15),
          Icon(Icons.chat_bubble_outline, size: 26),
          SizedBox(width: 15),
          Icon(Icons.send_outlined, size: 26)
        ]),
      ),
      Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text("${data.likes} likes", style: const TextStyle(fontWeight: FontWeight.bold))),
      Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          child: Text.rich(TextSpan(children: [
            TextSpan(text: "${data.username} ", style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: data.caption)
          ]))),
      const SizedBox(height: 10),
    ]);
  }
}

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});
  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  File? _selectedFile;
  Future<void> _goToImagePicker() async {
    final File? file = await Navigator.push(context, MaterialPageRoute(builder: (_) => const ImagePickerScreen()));
    if (file != null) setState(() => _selectedFile = file);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Post')),
      body: Center(
        child: Column(
          children: [
            if (_selectedFile != null) Image.file(_selectedFile!, height: 300),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _goToImagePicker, child: const Text("Select Media")),
          ],
        ),
      ),
    );
  }
}

class ImagePickerScreen extends StatefulWidget {
  const ImagePickerScreen({super.key});
  @override
  State<ImagePickerScreen> createState() => _ImagePickerScreenState();
}

class _ImagePickerScreenState extends State<ImagePickerScreen> {
  final ImagePicker _picker = ImagePicker();
  Future<void> _pick(ImageSource source) async {
    final XFile? picked = await _picker.pickImage(source: source);
    if (picked != null) Navigator.pop(context, File(picked.path));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gallery")),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(icon: const Icon(Icons.photo, size: 50), onPressed: () => _pick(ImageSource.gallery)),
          IconButton(icon: const Icon(Icons.camera_alt, size: 50), onPressed: () => _pick(ImageSource.camera)),
        ],
      ),
    );
  }
}
