import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/Cubits/TendersCubit.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/Bloc/States/TendersStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/pages/homePage.dart';

class AddTenderPage extends StatefulWidget {
  static String id = "AddTenderPage";

  const AddTenderPage({super.key});

  @override
  _AddTenderPageState createState() => _AddTenderPageState();
}

class _AddTenderPageState extends State<AddTenderPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _universityController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  DateTime? _endDate;
  String _type = "Open";
  double _progress = 0.0;

  Future<void> _pickEndDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 30)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        _endDate = picked;
      });
    }
  }

  void _saveTender() {
    if (_formKey.currentState!.validate() && _endDate != null) {
      final tender = {
        "title": _titleController.text,
        "university": _universityController.text,
        "category": _categoryController.text,
        "endDate": DateFormat('d/M/yyyy').format(_endDate!),
        "price": _priceController.text,
        "descripion": _descriptionController.text,
        "type": _type,
        "progress": _progress,
      };

      final cubit = context.read<TendersCubit>();
      final authState = context.read<AuthCubit>().state;
      if (authState is LogInSuccess) {
        String token = authState.token;
        cubit.Add_Tender(  tender);
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields and select date")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Add New Tender"),
        backgroundColor: kThemeColor,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: BlocConsumer<TendersCubit, TendersStates>(
        listener: (context, state) {
          if (state is TenderAddSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
            Navigator.pushNamedAndRemoveUntil(
              context,
              HomePage.id,
              (route) => false,
            );
          } else if (state is TenderAddFailed) {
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
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: "Tender Title",
                          prefixIcon: Icon(Icons.title),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value!.isEmpty ? "Please enter a title" : null,
                      ),
                      const SizedBox(height: 16),

                      // University
                      TextFormField(
                        controller: _universityController,
                        decoration: const InputDecoration(
                          labelText: "University",
                          prefixIcon: Icon(Icons.school),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value!.isEmpty ? "Please enter a university" : null,
                      ),
                      const SizedBox(height: 16),

                      // Category
                      TextFormField(
                        controller: _categoryController,
                        decoration: const InputDecoration(
                          labelText: "Category",
                          prefixIcon: Icon(Icons.category),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value!.isEmpty ? "Please enter a category" : null,
                      ),
                      const SizedBox(height: 16),

                      // End Date
                      InkWell(
                        onTap: _pickEndDate,
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            labelText: "End Date",
                            prefixIcon: Icon(Icons.calendar_today),
                            border: OutlineInputBorder(),
                          ),
                          child: Text(
                            _endDate == null
                                ? "Select end date"
                                : DateFormat('d/M/yyyy').format(_endDate!),
                            style: TextStyle(
                              color: _endDate == null
                                  ? Colors.grey
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Price
                      TextFormField(
                        controller: _priceController,
                        decoration: const InputDecoration(
                          labelText: "Price",
                          prefixIcon: Icon(Icons.monetization_on),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value!.isEmpty ? "Please enter a price" : null,
                      ),
                      const SizedBox(height: 16),

                      // Description
                      TextFormField(
                        controller: _descriptionController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: "Description",
                          prefixIcon: Icon(Icons.description),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) => value!.isEmpty
                            ? "Please enter a description"
                            : null,
                      ),
                      const SizedBox(height: 16),

                      // Type Dropdown
                      DropdownButtonFormField<String>(
                        value: _type,
                        items: const [
                          DropdownMenuItem(value: "Open", child: Text("Open")),
                          DropdownMenuItem(
                            value: "Restricted",
                            child: Text("Restricted"),
                          ),
                          DropdownMenuItem(
                            value: "Closed",
                            child: Text("Closed"),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _type = value!;
                          });
                        },
                        decoration: const InputDecoration(
                          labelText: "Tender Type",
                          prefixIcon: Icon(Icons.lock_open),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Progress Slider
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Progress",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Slider(
                            value: _progress,
                            onChanged: (value) {
                              setState(() {
                                _progress = value;
                              });
                            },
                            min: 0,
                            max: 1,
                            divisions: 10,
                            label: "${(_progress * 100).toStringAsFixed(0)}%",
                            activeColor: Colors.blueAccent,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      ElevatedButton.icon(
                        onPressed: _saveTender,
                        icon: const Icon(Icons.save, color: Colors.white),
                        label: const Text(
                          "Save Tender",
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

              if (state is TenderAddLoading)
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
    );
  }
}
