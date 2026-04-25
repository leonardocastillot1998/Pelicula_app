import 'package:flutter/material.dart';
import 'package:peliculas_app/providers/movies_provider.dart';
import 'package:peliculas_app/widgets/widgets.dart';
import 'package:peliculas_app/models/models.dart';
import 'package:peliculas_app/helpers/search_delegate.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final moviesProvider = Provider.of<MoviesProvider>(context);
    print((moviesProvider.onDisplayMovies));
    return Scaffold(
      appBar: AppBar(
        title: Text('Peliculas en Cartelera'),
        elevation: 0,
        actions: [
          IconButton(
           onPressed: () => showSearch(
            context: context,
            delegate: MovieSearchDelegate(),
    ),
      icon: Icon(Icons.search_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CardSwiper(movies: moviesProvider.onDisplayMovies),
            //listado de peliculas horizontal

            MovieSlider(
              movies: moviesProvider.popularMovies,
              title:'Populares',
              onNextPage: () => moviesProvider.getPopularMovies(),
            ),
          ],
        ),
      ),
    );
  }
}
