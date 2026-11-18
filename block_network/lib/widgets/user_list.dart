import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/user_bloc.dart';
import '../bloc/user_state.dart';

class UserList extends StatelessWidget {
  const UserList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserBloc, UserState>(
      builder: (context, state) {
        if (state is UserEmptyState) {
          return const Center(child: Text('Список пуст. Нажмите кнопку Load.'));
        }
        if (state is UserLoadingState) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is UserLoadedState) {
          return ListView.builder(
            itemCount: state.loadedUser.length,
            itemBuilder: (context, index) {
              final user = state.loadedUser.length > index ? state.loadedUser[index] : null;
              if (user == null) return const SizedBox.shrink();
              
              // Четные строки подкрашиваем в светло-голубой, нечетные оставляем с системным фоном
              final bool isEvenRow = index % 2 != 0;
              
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                color: isEvenRow ? Colors.lightBlue.shade50 : null, // null берет основной цвет фона приложения
                child: Row(
                  children: [
                    Text('ID: ${user.id}', style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(user.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                          Text('Email: ${user.email}', style: const TextStyle(fontSize: 13)),
                          Text('Phone: ${user.phone}', style: const TextStyle(fontSize: 13)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }
        if (state is UserErrorState) {
          return Center(child: Text(state.error, style: const TextStyle(color: Colors.red)));
        }
        return const SizedBox.shrink();
      },
    );
  }
}