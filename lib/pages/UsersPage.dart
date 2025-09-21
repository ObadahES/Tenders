import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/Cubits/UserSelectionCubit.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/Bloc/States/UserStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/pages/homePage.dart';
import 'package:tenders/widgets/BottomBar/BottomBar.dart';
import 'package:tenders/widgets/DrawerWidgets/Drawer.dart';
import 'package:tenders/widgets/UserCard.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});
  static String id = "UsersPage";

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  int selectedIndex = 2;
  int _selectedItemBottomBar = 0;

  @override
  Widget build(BuildContext context) {
    final tenderId = ModalRoute.of(context)!.settings.arguments as String;

    return BlocProvider(
      create: (_) {
        final cubit = UserSelectionCubit();
        final authState = context.read<AuthCubit>().state;
        if (authState is LogInSuccess) {
          String token = authState.token;
          cubit.Get_All_Users( tenderId);
        }
        return cubit;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: kThemeColor,
          iconTheme: const IconThemeData(color: Colors.white),
          title: const Text("Users", style: TextStyle(color: Colors.white)),
        ),
        body: BlocBuilder<UserSelectionCubit, Userstates>(
          builder: (context, state) {
            if (state is UserLoadingState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is UsersLoaded) {
              final users = state.users;
              if (users.isEmpty) {
                return const Center(child: Text("No users available"));
              }

              return Column(
                children: [
                  if (state.hour > 0)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "عدد المستخدمين المحددين: ${state.hour}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        final user = users[index];
                        final isSelected = state.selectedUserIds.contains(
                          user.id,
                        );

                        return GestureDetector(
                          onTap: () {
                            context
                                .read<UserSelectionCubit>()
                                .toggleUserSelection(user, context);
                          },
                          child: UserCard(user: user, isSelected: isSelected),
                        );
                      },
                    ),
                  ),
                ],
              );
            } else if (state is UsersFailure) {
              return Center(child: Text("Error: ${state.users}"));
            }
            return const SizedBox();
          },
        ),

        drawer: DrawerSideBar(selectedIndex: selectedIndex),
        bottomNavigationBar: BottomBar(
          selectedItemBottomBar: _selectedItemBottomBar,
        ),
        bottomSheet: BlocBuilder<UserSelectionCubit, Userstates>(
          builder: (context, state) {
            return Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ElevatedButton(
                        onPressed:
                            (state is UsersLoaded &&
                                state.selectedUserIds.isNotEmpty)
                            ? () {
                                final authState = context
                                    .read<AuthCubit>()
                                    .state;
                                if (authState is LogInSuccess) {
                                  final token = authState.token;
                                  context.read<UserSelectionCubit>().Add_Users(
                                    token,
                                    state.selectedUserIds,
                                    tenderId,
                                  );
                                }
                              }
                            : null,
                        style: ButtonStyle(
                          minimumSize: MaterialStateProperty.all(
                            const Size(double.infinity, 48),
                          ),
                          shape: MaterialStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          backgroundColor:
                              MaterialStateProperty.resolveWith<Color>((
                                states,
                              ) {
                                if (states.contains(MaterialState.disabled)) {
                                  return Colors
                                      .grey
                                      .shade400; // لون باهت عند التعطيل
                                }
                                return kThemeColor; // لون الزر الطبيعي
                              }),
                          foregroundColor: MaterialStateProperty.all(
                            Colors.white,
                          ),
                        ),
                        child: const Text("Confirm"),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const HomePage(),
                            ),
                            (route) => false,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.red,
                          side: const BorderSide(
                            color: Colors.red,
                          ), // إضافة إطار أحمر
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text("Cancel"),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
