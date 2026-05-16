import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:movie_discovery/data/datasources/movie_local_datasource.dart';
import 'package:movie_discovery/data/models/movie_model.dart';
import 'package:movie_discovery/data/repositories/movie_repository_impl.dart';

class MockMovieLocalDataSource extends Mock implements MovieLocalDataSource {}

void main() {
  late MockMovieLocalDataSource mockDataSource;
  late MovieRepositoryImpl repository;

  setUp(() {
    mockDataSource = MockMovieLocalDataSource();
    repository = MovieRepositoryImpl(localDataSource: mockDataSource);
  });

  final tMovieModel = MovieModel(
    id: 1,
    title: 'Test Movie',
    overview: 'Overview',
    releaseDate: '2024-01-01',
    voteAverage: 8.5,
    runtime: 120,
    genres: ['Action'],
    posterUrl: 'poster.jpg',
    backdropUrl: 'backdrop.jpg',
  );

  final tMovieModelList = [tMovieModel];

  group('getMovies', () {
    test('should return list of movies when data source is successful', () async {
      // arrange
      when(() => mockDataSource.getMovies()).thenAnswer((_) async => tMovieModelList);

      // act
      final result = await repository.getMovies();

      // assert
      expect(result, equals(tMovieModelList));
      verify(() => mockDataSource.getMovies()).called(1);
    });

    test('should throw exception when data source fails', () async {
      // arrange
      when(() => mockDataSource.getMovies()).thenThrow(Exception('Data error'));

      // act
      final call = repository.getMovies;

      // assert
      expect(() => call(), throwsA(isA<Exception>()));
    });
  });

  group('searchMovies', () {
    test('should return filtered movies based on query', () async {
      // arrange
      when(() => mockDataSource.getMovies()).thenAnswer((_) async => [
        tMovieModel,
        MovieModel(
          id: 2,
          title: 'Another Movie',
          overview: '...',
          releaseDate: '...',
          voteAverage: 1.0,
          runtime: 1,
          genres: [],
          posterUrl: '',
          backdropUrl: '',
        ),
      ]);

      // act
      final result = await repository.searchMovies('test');

      // assert
      expect(result.length, 1);
      expect(result.first.title, 'Test Movie');
    });
  });
}
