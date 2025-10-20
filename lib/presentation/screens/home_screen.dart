import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profile_explorer/presentation/providers/riverpod.dart';
import 'package:profile_explorer/presentation/widgets/country_filter.dart';
import 'package:profile_explorer/presentation/widgets/profile_grid_widget.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // We watch the main provider to get access to the state for the filter dialog
    final userState = ref.watch(userNotifierProvider);
    // We watch the NEW derived provider to get the list to display
    final filteredUsers = ref.watch(filteredUsersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profiles'),
        centerTitle: true,
        actions: [
          // The filter button
          if (userState is UserLoaded)
            IconButton(
              icon: Icon(
                userState.selectedCountry == null
                    ? Icons.filter_list
                    : Icons.filter_list_off,
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => CountryFilterDialog(
                    countries: userState.availableCountries,
                    selectedCountry: userState.selectedCountry,
                  ),
                );
              },
            ),
        ],
      ),
      body: Center(
        child: switch (userState) {
          UserInitial() || UserLoading() => const CircularProgressIndicator(),

          // CORRECTED: No longer needs to extract 'users' here
          // because we get the list from 'filteredUsersProvider'.
          UserLoaded() => RefreshIndicator(
            onRefresh: () =>
                ref.read(userNotifierProvider.notifier).fetchUsers(),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemCount: filteredUsers.length,
                itemBuilder: (context, index) {
                  return ProfileGridItem(user: filteredUsers[index]);
                },
              ),
            ),
          ),

          UserError(:final message) => Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              message,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
              textAlign: TextAlign.center,
            ),
          ),
        },
      ),
    );
  }
}
