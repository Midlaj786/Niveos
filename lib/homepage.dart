import 'package:flick_find/fecthdata.dart';
import 'package:flick_find/model_class.dart';
import 'package:flutter/material.dart';

class MovieHomePage extends StatefulWidget {
  @override
  State<MovieHomePage> createState() => _MovieHomePageState();
}

class _MovieHomePageState extends State<MovieHomePage> {
  late Future<List<MovieModel>> trendingMovies;
  void _fetchTrendingMovies() {
    setState(() {
      trendingMovies = fetchMovies("");
    });
  }

  final List<String> categories = [
    'Action',
    'Drama',
    'Comedy',
    'Horror',
    'Sci-Fi'
  ];
  @override
  void initState() {
    super.initState();
    _fetchTrendingMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Movie Review Search'),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search for movies...',
                prefixIcon: Icon(Icons.search),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            SizedBox(height: 20),

            // Categories
            Text("Categories",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return Chip(
                    label: Text(categories[index]),
                    backgroundColor: Colors.grey[200],
                  );
                },
                separatorBuilder: (context, index) => SizedBox(width: 10),
              ),
            ),
            SizedBox(height: 20),

            // Trending Movies
            Text("Trending",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            SizedBox(
                height: 250,
                child: FutureBuilder<List<MovieModel>>(
                    future: trendingMovies,
                    builder: (context, snapshot){
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return Center(child: Text('No movies found'));
                      }
                      
                      final movies = snapshot.data!;
                  return ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: movies.length,
                    separatorBuilder: (context, index) => SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final movie = movies[index];
                      return Container(
                        width: 150,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                movie.posterPath.isNotEmpty
                                    ? 'https://image.tmdb.org/t/p/w500${movie.posterPath}'
                                    : 'https://via.placeholder.com/150',
                                height: 200,
                                width: 150,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              movie.title,
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      
            );});})
        )],
        ),
      ),
    );
  }
}
