import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/views/widgets/article_widget_item.dart';
import 'package:news_app/features/search/search_cubit/search_cubit.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final searchCubit = BlocProvider.of<SearchCubit>(context);
    return Scaffold(
      appBar: AppBar(title: const Center(child: Text('Search'))),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search news by title...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: BlocBuilder<SearchCubit, SearchState>(
                  bloc: searchCubit,
                  buildWhen: (previous, current) =>
                      current is Searching ||
                      current is SearchResultsLoaded ||
                      current is SearchResultsError,
                  builder: (context, state) {
                    if (state is Searching) {
                      return const TextButton(
                        onPressed: null,
                        child: Text('search'),
                      );
                    }
                    return TextButton(
                      onPressed: () async =>
                          await searchCubit.search(_searchController.text),
                      child: const Text('search'),
                    );
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            BlocBuilder<SearchCubit, SearchState>(
              bloc: searchCubit,
              buildWhen: (previous, current) =>
                  current is Searching ||
                  current is SearchResultsLoaded ||
                  current is SearchResultsError,
              builder: (context, state) {
                if (state is Searching) {
                  return const Center(
                    child: CircularProgressIndicator.adaptive(),
                  );
                } else if (state is SearchResultsLoaded) {
                  final articles = state.articles;
                  if (articles.isEmpty) {
                    return const Center(child: Text('No results found'));
                  } else {
                    return Expanded(
                      child: ListView.separated(
                        itemCount: articles.length,
                        itemBuilder: (context, index) {
                          final article = articles[index];
                          return ArticleWidgetItem(article: article);
                        },
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 8.0),
                      ),
                    );
                  }
                } else if (state is SearchResultsError) {
                  return Center(child: Text('Error: ${state.message}'));
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
