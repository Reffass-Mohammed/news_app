import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/routes/app_routes.dart';
import 'package:news_app/core/views/widgets/app_bar_button.dart';
import 'package:news_app/core/views/widgets/app_drawer.dart';
import 'package:news_app/features/home/home_cubit/home_cubit.dart';
import 'package:news_app/features/home/views/widgets/custom_carousel_slider.dart';
import 'package:news_app/features/home/views/widgets/recommendations_list_widget.dart';
import 'package:news_app/features/home/views/widgets/title_headlines_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final homeCubit = HomeCubit();
        homeCubit.getTopHeadlines();
        homeCubit.getRecommendationItems();
        return homeCubit;
      },
      child: Builder(
        builder: (context) {
          final homeCubit = BlocProvider.of<HomeCubit>(context);
          return Scaffold(
            key: _scaffoldKey,
            appBar: AppBar(
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: AppBarButton(
                  onTap: () {
                    _scaffoldKey.currentState?.openDrawer();
                  },
                  icon: Icons.menu,
                ),
              ),
              actions: [
                AppBarButton(
                  onTap: () => Navigator.pushNamed(context, AppRoutes.search),
                  icon: Icons.search,
                  hasPaddingBetween: true,
                ),
                const SizedBox(width: 8.0),
                AppBarButton(
                  onTap: () {},
                  icon: Icons.notifications_none_rounded,
                  hasPaddingBetween: true,
                ),
                const SizedBox(width: 12.0),
              ],
            ),
            drawer: const AppDrawer(),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    TitleHeadlinesWidget(title: 'Breaking News', onTap: () {}),
                    SizedBox(
                      height: 250,
                      width: double.infinity,
                      child: BlocBuilder<HomeCubit, HomeState>(
                        bloc: homeCubit,
                        buildWhen: (previous, current) =>
                            current is TopHeadlinesLoading ||
                            current is TopHeadlinesError ||
                            current is TopHeadlinesLoaded,
                        builder: (context, state) {
                          if (state is TopHeadlinesLoading) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          } else if (state is TopHeadlinesError) {
                            return Center(child: Text(state.message));
                          } else if (state is TopHeadlinesLoaded) {
                            final articles = state.articles;
                            return CustomCarouselSlider(
                              articles: articles ?? [],
                            );
                          } else {
                            return const SizedBox.shrink();
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 16.0),
                    TitleHeadlinesWidget(
                      title: 'Recommendations',
                      onTap: () {},
                    ),
                    BlocBuilder<HomeCubit, HomeState>(
                      bloc: homeCubit,
                      buildWhen: (previous, current) =>
                          current is RecommendedNewsLoading ||
                          current is RecommendedNewsError ||
                          current is RecommendedNewsLoaded,
                      builder: (context, state) {
                        if (state is RecommendedNewsLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (state is RecommendedNewsError) {
                          return Center(child: Text(state.message));
                        } else if (state is RecommendedNewsLoaded) {
                          final articles = state.articles;
                          return RecommendationsListWidget(
                            articles: articles ?? [],
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
