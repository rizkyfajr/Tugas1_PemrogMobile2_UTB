import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const MovieApp());

class MovieApp extends StatelessWidget {
  const MovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F12),
        useMaterial3: true,
      ),
      home: const RootShell(),
    );
  }
}

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  late final _pages = <Widget>[
    const HomeTab(),
    const GenreTab(),
    const FavoriteTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF0F0F12),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.category_outlined), label: 'Genre'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Favorite'),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  static final nowPlaying = [
    Movie(
      title: 'Deadpool & Wolverine',
      overview: 'Duo antihero yang super berantakan.',
      poster: 'assets/images/deadpool.jpg',
    ),
    Movie(
      title: 'Dune: Part Two',
      overview: 'Paul bergandeng dengan Fremen.',
      poster: 'assets/images/dune.jpg',
    ),
    Movie(
      title: 'Inside Out 2',
      overview: 'Emosi baru, drama baru.',
      poster: 'assets/images/insideout2.jpg',
    ),
  ];

  static final trending = [
    Movie(title: 'Bad Boys', poster: 'assets/images/deadpool.jpg'),
    Movie(title: 'Joker', poster: 'assets/images/insideout2.jpg'),
    Movie(title: 'Oppenheimer', poster: 'assets/images/dune.jpg'),
  ];

  static final popular = [
    Movie(title: 'John Wick', poster: 'assets/images/deadpool.jpg'),
    Movie(title: 'Avengers', poster: 'assets/images/insideout2.jpg'),
    Movie(title: 'Interstellar', poster: 'assets/images/dune.jpg'),
  ];

  static final topRated = [
    Movie(title: 'The Dark Knight', poster: 'assets/images/deadpool.jpg'),
    Movie(title: 'The Godfather', poster: 'assets/images/dune.jpg'),
    Movie(title: 'Whiplash', poster: 'assets/images/insideout2.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            const _PageTitle(),
            const SizedBox(height: 8),
            SectionNowPlaying(movies: nowPlaying),
            const SizedBox(height: 16),
            SectionRow(title: 'Trending', items: trending),
            const SizedBox(height: 8),
            SectionRow(title: 'Popular', items: popular),
            const SizedBox(height: 8),
            SectionRow(title: 'Top Rated', items: topRated),
          ],
        ),
      ),
    );
  }
}

class GenreTab extends StatelessWidget {
  const GenreTab({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Genre (placeholder)', style: TextStyle(fontSize: 18)));
  }
}

class FavoriteTab extends StatelessWidget {
  const FavoriteTab({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Favorite (placeholder)', style: TextStyle(fontSize: 18)));
  }
}

class Movie {
  final String title;
  final String poster;
  final String? overview;
  const Movie({required this.title, required this.poster, this.overview});
}

class _PageTitle extends StatelessWidget {
  const _PageTitle();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Text(
            'Task 1',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.purpleAccent,
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(width: 8),
          Text(
            'Now Showing',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white70,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class SectionNowPlaying extends StatefulWidget {
  final List<Movie> movies;
  const SectionNowPlaying({super.key, required this.movies});

  @override
  State<SectionNowPlaying> createState() => _SectionNowPlayingState();
}

class _SectionNowPlayingState extends State<SectionNowPlaying> {
  final _controller = PageController(viewportFraction: 0.88);
  int active = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted) return;
      final next = (active + 1) % widget.movies.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Text(
                'Now Playing',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const Spacer(),
              Icon(Icons.play_circle, size: 20, color: Colors.white70),
            ],
          ),
        ),
        SizedBox(
          height: 260,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.movies.length,
            onPageChanged: (i) => setState(() => active = i),
            itemBuilder: (context, index) {
              final m = widget.movies[index];
              return AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.scale(
                    scale: index == active ? 1.0 : 0.95,
                    child: child,
                  );
                },
                child: _PosterCard(movie: m),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < widget.movies.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: active == i ? 18 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: active == i ? Colors.white : Colors.white24,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _PosterCard extends StatelessWidget {
  final Movie movie;
  const _PosterCard({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              movie.poster,
              fit: BoxFit.cover,
            ),
            const _BottomGradient(),
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: _TitleAndOverview(
                      title: movie.title,
                      overview: movie.overview ?? '',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(6),
                    child: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.black),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomGradient extends StatelessWidget {
  const _BottomGradient();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      height: 120,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Colors.black87, Colors.transparent],
          ),
        ),
      ),
    );
  }
}

class _TitleAndOverview extends StatelessWidget {
  final String title;
  final String overview;
  const _TitleAndOverview({required this.title, required this.overview});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          overview,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.white70,
              ),
        ),
      ],
    );
  }
}

class SectionRow extends StatelessWidget {
  final String title;
  final List<Movie> items;
  const SectionRow({super.key, required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Row(
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const Spacer(),
              Text(
                'More',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white60,
                    ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 190,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final m = items[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Thumb(poster: m.poster),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: 120,
                    child: Text(
                      m.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Thumb extends StatelessWidget {
  final String poster;
  const _Thumb({required this.poster});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 160,
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(blurRadius: 8, color: Colors.black26)],
        image: DecorationImage(
          image: AssetImage(poster),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
