import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/user.dart';
import '../services/user_repository.dart';
import 'user_event.dart';
import 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository userRepository;

  UserBloc({required this.userRepository}) : super(UserEmptyState()) {
    on<UserLoadEvent>((event, emit) async {
      emit(UserLoadingState());
      try {
        final List<User> loadedUserList = await userRepository.getAllUsers();
        emit(UserLoadedState(loadedUser: loadedUserList));
      } catch (_) {
        emit(UserErrorState(error: 'Произошла ошибка при загрузке'));
      }
    });

    on<UserClearEvent>((event, emit) async {
      emit(UserEmptyState());
    });
  }
}