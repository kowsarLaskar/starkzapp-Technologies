import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;
import 'package:collection/collection.dart';
import 'package:profile_explorer/core/failures.dart';
import 'package:profile_explorer/data/user_remote_data_source.dart';
import 'package:profile_explorer/data/user_repository_implementation.dart';
import 'package:profile_explorer/domain/get_users.dart';
import 'package:equatable/equatable.dart';
import 'package:profile_explorer/domain/user_entity.dart';
import 'package:profile_explorer/domain/user_repository.dart';

// 1. STATE DEFINITION
sealed class UserState extends Equatable {
  const UserState();
  @override
  List<Object?> get props => [];
}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

// UPDATED: UserLoaded state now tracks the full list and the filter.
class UserLoaded extends UserState {
  final List<UserEntity> allUsers;
  final String? selectedCountry;

  const UserLoaded(this.allUsers, {this.selectedCountry});

  // Helper to get a sorted, unique list of countries for the filter dialog
  List<String> get availableCountries {
    return allUsers.map((user) => user.city).toSet().sorted();
  }

  @override
  List<Object?> get props => [allUsers, selectedCountry];
}

class UserError extends UserState {
  final String message;
  const UserError(this.message);
  @override
  List<Object> get props => [message];
}

// 2. DEPENDENCY INJECTION PROVIDERS (Unchanged)
final httpClientProvider = Provider<http.Client>((ref) => http.Client());
final userRemoteDataSourceProvider = Provider<UserRemoteDataSource>((ref) {
  return UserRemoteDataSourceImpl(client: ref.watch(httpClientProvider));
});
final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepositoryImpl(
    remoteDataSource: ref.watch(userRemoteDataSourceProvider),
  );
});
final getUsersProvider = Provider<GetUsers>((ref) {
  return GetUsers(ref.watch(userRepositoryProvider));
});

// --- NEW PROVIDER ---
// This derived provider automatically gives the UI the correct list of users.
// If a filter is applied, it returns the filtered list; otherwise, it returns all users.
final filteredUsersProvider = Provider<List<UserEntity>>((ref) {
  final state = ref.watch(userNotifierProvider);
  if (state is UserLoaded) {
    if (state.selectedCountry == null) {
      return state.allUsers; // No filter
    } else {
      return state.allUsers
          .where((user) => user.city == state.selectedCountry)
          .toList();
    }
  }
  return []; // Return empty list for initial, loading, or error states
});

// 3. STATE NOTIFIER PROVIDER
final userNotifierProvider = StateNotifierProvider<UserNotifier, UserState>((
  ref,
) {
  return UserNotifier(getUsers: ref.watch(getUsersProvider));
});

class UserNotifier extends StateNotifier<UserState> {
  final GetUsers _getUsers;

  UserNotifier({required GetUsers getUsers})
    : _getUsers = getUsers,
      super(UserInitial()) {
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    state = UserLoading();
    final failureOrUsers = await _getUsers();
    failureOrUsers.fold(
      (failure) => state = UserError(_mapFailureToMessage(failure)),
      // UPDATED: Sets the initial state with the full user list and no filter.
      (users) => state = UserLoaded(users),
    );
  }

  // --- NEW METHOD ---
  // Updates the state with the user's selected country filter.
  void filterByCountry(String? country) {
    final currentState = state;
    if (currentState is UserLoaded) {
      state = UserLoaded(currentState.allUsers, selectedCountry: country);
    }
  }

  // UPDATED: Now preserves the filter when a user is liked/unliked.
  void toggleLike(String userId) {
    final currentState = state;
    if (currentState is UserLoaded) {
      final updatedUsers = currentState.allUsers.map((user) {
        if (user.id == userId) {
          return user.copyWith(isLiked: !user.isLiked);
        }
        return user;
      }).toList();
      state = UserLoaded(
        updatedUsers,
        selectedCountry: currentState.selectedCountry,
      );
    }
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure) {
      case ServerFailure _:
        return 'Server Error: Could not fetch data.';
      case NetworkFailure _:
        return 'Network Error: Please check your connection.';
      default:
        return 'An unexpected error occurred.';
    }
  }
}
