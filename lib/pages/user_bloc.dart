import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_3/pages/user_event.dart';
import 'package:flutter_bloc_3/pages/user_state.dart';
import 'package:flutter_bloc_3/pages/user_repository.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UsersRepository usersRepository;

  UserBloc({required this.usersRepository}) : super(UserEmptyState()) {
    on<UserLoadEvent>((event, emit) async {
      emit(UserLoadingState());

      try {
        final loadedUserList = await usersRepository.getAllUsers();

        emit(UserLoadedState(loadedUser: loadedUserList));
      } catch (error) {
        emit(UserErrorState());
      }
    });

    on<UserClearEvent>((event, emit) {
      emit(UserEmptyState());
    });
  }
}
