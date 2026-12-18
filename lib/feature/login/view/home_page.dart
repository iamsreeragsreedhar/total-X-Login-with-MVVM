import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/shared_widgets/cutom_textfield.dart';
import 'package:flutter_application_1/core/shared_widgets/profile_card.dart';
import 'package:flutter_application_1/core/shared_widgets/snackbar.dart';
import 'package:flutter_application_1/feature/login/viewmodel/auth_bloc/auth/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController seachfiledController = TextEditingController();
  @override
  void initState() {
    context.read<AuthBloc>().add(AuthEvent.getUserdetails());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/add_user');
        },
        child: const Icon(Icons.add),
      ),

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(31, 0, 0, 0),
        title: const Text('Home', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18)),
      ),
      body: RefreshIndicator(
        onRefresh: () {
          context.read<AuthBloc>().add(AuthEvent.getUserdetails());
          return Future.value();
        },

        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state.loadingStatus == AuthLoadingStatus.success) {
              // AppSnackbar.success(context, 'User details fetched successfully');
            } else if (state.loadingStatus == AuthLoadingStatus.error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.msg ?? 'An error occurred'),
                  backgroundColor: Colors.red,
                ),
              );
            }
            if (state.loadingStatus == AuthLoadingStatus.error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.msg ?? 'An error occurred'),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          onchanged: (value) {
                            context.read<AuthBloc>().add(AuthEvent.searchUserdetails(value));
                          },

                          prefixIcon: Icons.search,
                          controller: seachfiledController,
                          hint: "Enter user name",
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          String selectedSort = 'all';

                          showModalBottomSheet(
                            context: context,
                            backgroundColor: Colors.white,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                            ),
                            builder: (context) {
                              return StatefulBuilder(
                                builder: (context, setModalState) {
                                  return Container(
                                    height: 350,
                                    padding: const EdgeInsets.all(16),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          "Sort",
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 18,
                                          ),
                                        ),

                                        const SizedBox(height: 10),

                                        RadioListTile<String>(
                                          title: const Text("All"),
                                          value: 'all',
                                          groupValue: selectedSort,
                                          onChanged: (value) {
                                            setModalState(() {
                                              selectedSort = value!;
                                            });
                                          },
                                        ),

                                        RadioListTile<String>(
                                          title: const Text("Age : Below 25"),
                                          value: 'below_25',
                                          groupValue: selectedSort,
                                          onChanged: (value) {
                                            setModalState(() {
                                              selectedSort = value!;
                                            });
                                          },
                                        ),

                                        RadioListTile<String>(
                                          title: const Text("Age : Above 25"),
                                          value: 'above_25',
                                          groupValue: selectedSort,
                                          onChanged: (value) {
                                            setModalState(() {
                                              selectedSort = value!;
                                            });
                                          },
                                        ),

                                        const Spacer(),

                                        SizedBox(
                                          width: double.infinity,
                                          child: ElevatedButton(
                                            onPressed: () {
                                              context.read<AuthBloc>().add(
                                                AuthEvent.sortUserdetails(selectedSort),
                                              );
                                              print("Selected sort: $selectedSort");
                                              Navigator.pop(context, selectedSort);
                                            },
                                            child: const Text("Apply"),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          ).then((value) {
                            if (value != null) {
                              debugPrint("Selected sort: $value");
                            }
                          });
                        },
                        icon: Container(
                          width: 36,
                          height: 36,
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: const Color(0xFF111111),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Image.asset(
                            'assets/logo/filter.png',
                            color: Colors.white,
                            colorBlendMode: BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),

                  Text("Users Lists", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                  SizedBox(height: 10),
                  Expanded(
                    child:
                        state.authtype == Authtype.getuserdetails &&
                            state.loadingStatus == AuthLoadingStatus.loading
                        ? Center(
                            child: LoadingAnimationWidget.twistingDots(
                              leftDotColor: const Color(0xFF1A1A3F),
                              rightDotColor: const Color(0xFFEA3799),
                              size: 50,
                            ),
                          )
                        : ListView.builder(
                            itemCount: state.userList.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              return UserProfileCard(
                                name: state.userList[index].name,
                                age: state.userList[index].age!,
                                imageUrl:
                                    state.userList[index].profileImage ??
                                    'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_960_720.png',
                              );
                            },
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
