import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_app/core/utils/app_colors.dart';
import 'package:medical_app/core/utils/app_text_styles.dart';
import 'package:medical_app/core/widgets/custom_search_field.dart';
import 'package:medical_app/feature/doctors/presentation/cubit/search_doctor_cubit/search_doctor_cubit.dart';
import 'package:medical_app/feature/home/presentaion/widgets/home_banner..dart';
import 'package:medical_app/feature/home/presentaion/widgets/search_doctor_results.dart';

import 'home_categories.dart';
import 'home_header.dart';
import 'top_doctors_section.dart';

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  final TextEditingController _searchController = TextEditingController();

  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    final isQueryNotEmpty = query.trim().isNotEmpty;

    setState(() {
      _isSearching = isQueryNotEmpty;
    });

    if (isQueryNotEmpty) {
      context.read<SearchDoctorCubit>().searchDoctors(query);
    } else {
      context.read<SearchDoctorCubit>().clearSearch();
    }
  }

  void _clearSearch() {
    _searchController.clear();
    _onSearchChanged('');
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const SizedBox(height: 16),

              const HomeHeader(),

              const SizedBox(height: 18),

              CustomSearchField(
                hintText: 'Search doctor, drugs, articles...',
                controller: _searchController,
                onChanged: _onSearchChanged,
              ),

              const SizedBox(height: 18),

              if (_isSearching)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Search Results',
                      style: AppTextStyles.semiBold16.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                    TextButton(
                      onPressed: _clearSearch,
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.textPrimary,
                      ),
                      child: const Text('Cancel'),
                    ),
                  ],
                ),

              if (!_isSearching) ...[
                const TopDoctorsSection(),
                const SizedBox(height: 12),
                const HomeBanner(),
                const SizedBox(height: 16),
                const HomeCategories(),
                const SizedBox(height: 20),
              ],
            ]),
          ),
        ),

        if (_isSearching)
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            sliver: SliverToBoxAdapter(child: SearchDoctorResults()),
          ),
      ],
    );
  }
}
