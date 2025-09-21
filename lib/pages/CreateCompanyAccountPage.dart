import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/Cubits/CompanyAccoutCubit.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/Bloc/States/CompanyAcountStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/pages/homePage.dart';
import 'package:tenders/widgets/DrawerWidgets/Drawer.dart';

class CreateCompanyAccountPage extends StatefulWidget {
  static String id = "CreateCompanyAccountPage";

  const CreateCompanyAccountPage({super.key});

  @override
  _CreateCompanyAccountPageState createState() =>
      _CreateCompanyAccountPageState();
}

class _CreateCompanyAccountPageState extends State<CreateCompanyAccountPage> {
  final _formKey = GlobalKey<FormState>();
  int selectedIndex = 2;

  List<TextEditingController> controllers = List.generate(
    5,
    (index) => TextEditingController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Create Company Account"),
        backgroundColor: kThemeColor,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: BlocConsumer<CompanyAccountCubit, CompanyAccountStates>(
        listener: (context, state) {
          if (state is CompanyAccountSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
            Navigator.pushNamedAndRemoveUntil(
              context,
              HomePage.id,
              (route) => false,
            );
          } else if (state is CompanyAccountFailed) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: controllers[0],
                        decoration: const InputDecoration(
                          labelText: "Company Name",
                          hintText: 'Enter your company name',
                          prefixIcon: Icon(Icons.title),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value!.isEmpty ? "Please enter a title" : null,
                      ),
                      const SizedBox(height: 16),

                      TextFormField(
                        controller: controllers[1],
                        decoration: const InputDecoration(
                          labelText: "Company Center",
                          hintText: 'Enter your company center',
                          prefixIcon: Icon(Icons.maps_home_work_outlined),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) => value!.isEmpty
                            ? "Please enter a company center"
                            : null,
                      ),
                      const SizedBox(height: 16),

                      TextFormField(
                        controller: controllers[2],
                        decoration: const InputDecoration(
                          labelText: "Email",
                          hintText: 'Enter your email',
                          prefixIcon: Icon(Icons.mail),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter a email";
                          }
                          final emailRegex = RegExp(
                            r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                          );
                          if (!emailRegex.hasMatch(value)) {
                            return "Enter a valid email address";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      TextFormField(
                        controller: controllers[3],
                        decoration: const InputDecoration(
                          labelText: "Phone",
                          hintText: 'Enter your company phone contact',
                          prefixIcon: Icon(Icons.phone),
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) =>
                            value!.isEmpty ? "Please enter a Phone" : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: controllers[4],
                        decoration: const InputDecoration(
                          labelText: "Details",
                          hintText: 'Enter your company details',
                          prefixIcon: Icon(Icons.details),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value!.isEmpty ? "Please enter a details" : null,
                      ),
                      const SizedBox(height: 16),

                      ElevatedButton.icon(
                        onPressed: () {
                          final body = {
                            "Company_Name": controllers[0].text,
                            "Company_Capital": controllers[1].text,
                            "Email": controllers[2].text,
                            "Phone": controllers[3].text,
                            "details": controllers[4].text,
                          };
                          final cubit = context.read<CompanyAccountCubit>();
                          final authCubit = context.read<AuthCubit>();
                          final authState = authCubit.state;
                          if (authState is LogInSuccess) {
                            final String token = authState.token;
                            cubit.CreateAccount(body);
                          }
                        },
                        icon: const Icon(Icons.save, color: Colors.white),
                        label: const Text(
                          "Confirm",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kThemeColor,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              if (state is CompanyAccountLoading)
                Container(
                  color: Colors.black.withOpacity(0.4),
                  child: const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                ),
            ],
          );
        },
      ),
      drawer: DrawerSideBar(selectedIndex: selectedIndex),
    );
  }
}
