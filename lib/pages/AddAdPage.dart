import 'package:flutter/material.dart';
import 'package:tenders/constants.dart';

class AddAdPage extends StatefulWidget {
  static String id = "AddAdPage";

  @override
  State<AddAdPage> createState() => _AddAdPageState();
}

class _AddAdPageState extends State<AddAdPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _authorityController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  final TextEditingController _publishDateController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _detailsController = TextEditingController();

  String _selectedType = "Public"; // Default value

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add New Ad", style: TextStyle(color: Colors.white)),
        backgroundColor: kThemeColor,
        iconTheme: IconThemeData(color: Colors.white),
        elevation: 4,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 5,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Type
                  Text("Type", style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _selectedType,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: ["Public", "Restricted", "Private"]
                        .map(
                          (type) =>
                              DropdownMenuItem(value: type, child: Text(type)),
                        )
                        .toList(),
                    onChanged: (val) {
                      setState(() => _selectedType = val!);
                    },
                  ),
                  SizedBox(height: 16),

                  // Title
                  _buildTextField(_titleController, "Title"),
                  SizedBox(height: 16),

                  // Authority
                  _buildTextField(_authorityController, "Authority"),
                  SizedBox(height: 16),

                  // Category
                  _buildTextField(_categoryController, "Category"),
                  SizedBox(height: 16),

                  // Publish Date
                  _buildTextField(
                    _publishDateController,
                    "Publish Date (DD/MM/YYYY)",
                  ),
                  SizedBox(height: 16),

                  // Price
                  _buildTextField(
                    _priceController,
                    "Price",
                    keyboard: TextInputType.number,
                  ),
                  SizedBox(height: 16),

                  // Details
                  _buildTextField(_detailsController, "Details", maxLines: 4),
                  SizedBox(height: 24),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonCardColor,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final adData = {
                            "type": _selectedType,
                            "title": _titleController.text.trim(),
                            "authority": _authorityController.text.trim(),
                            "category": _categoryController.text.trim(),
                            "publishDate": _publishDateController.text.trim(),
                            "price":
                                int.tryParse(_priceController.text.trim()) ?? 0,
                            "details": _detailsController.text.trim(),
                          };

                          print("New Ad Data: $adData");

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Ad Submitted Successfully ✅"),
                              backgroundColor: kThemeColor,
                            ),
                          );

                          Navigator.pop(context, adData);
                        }
                      },
                      child: Text(
                        "Submit Ad",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label, {
    TextInputType keyboard = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboard,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: kThemeColor, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "$label is required";
        }
        return null;
      },
    );
  }
}
