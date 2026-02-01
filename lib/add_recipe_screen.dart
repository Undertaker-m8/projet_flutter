import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'recipe.dart';
import 'database_helper.dart';

class AddRecipeScreen extends StatefulWidget {
  final Recipe? recipe;

  const AddRecipeScreen({super.key, this.recipe});

  @override
  _AddRecipeScreenState createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _dbHelper = DatabaseHelper.instance;
  final ImagePicker _picker = ImagePicker();

  late TextEditingController _nameController;
  late TextEditingController _detailsController;
  late TextEditingController _prepTimeController;
  late TextEditingController _nutritionController;

  File? _imageFile;
  String? _imageBase64;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.recipe?.name ?? '');
    _detailsController = TextEditingController(text: widget.recipe?.details ?? '');
    _prepTimeController = TextEditingController(text: widget.recipe?.prepTime.toString() ?? '');
    _nutritionController = TextEditingController(text: widget.recipe?.nutrition ?? '');
    if (widget.recipe?.imageBase64 != null) _imageBase64 = widget.recipe!.imageBase64;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _detailsController.dispose();
    _prepTimeController.dispose();
    _nutritionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _imageFile = File(image.path);
        _imageBase64 = null; // sera converti au save
      });
    }
  }

  Future<String?> _convertImageToBase64() async {
    if (_imageFile == null) return null;
    final bytes = await _imageFile!.readAsBytes();
    return base64Encode(bytes);
  }

  Future<void> _saveRecipe() async {
    if (_formKey.currentState!.validate()) {
      final imageBase64 = await _convertImageToBase64();
      final recipe = Recipe(
        id: widget.recipe?.id,
        name: _nameController.text,
        details: _detailsController.text,
        prepTime: int.parse(_prepTimeController.text),
        nutrition: _nutritionController.text,
        imageBase64: imageBase64 ?? _imageBase64,
      );

      if (widget.recipe == null) {
        await _dbHelper.create(recipe);
      } else {
        await _dbHelper.update(recipe);
      }

      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.recipe == null ? 'Ajouter recette' : 'Modifier'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Photo
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: _imageFile != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(_imageFile!, fit: BoxFit.cover),
                        )
                      : _imageBase64 != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.memory(
                                base64Decode(_imageBase64!),
                                fit: BoxFit.cover,
                              ),
                            )
                          : Icon(Icons.add_photo_alternate, size: 50, color: Colors.grey),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: 'Nom'),
                validator: (v) => v!.isEmpty ? 'Requis' : null,
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _prepTimeController,
                decoration: InputDecoration(labelText: 'Durée (min)'),
                keyboardType: TextInputType.number,
                validator: (v) {
                  final n = int.tryParse(v!);
                  return n == null || n <= 0 ? 'Nombre valide' : null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _nutritionController,
                decoration: InputDecoration(labelText: 'Nutrition'),
                validator: (v) => v!.isEmpty ? 'Requis' : null,
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _detailsController,
                decoration: InputDecoration(labelText: 'Instructions'),
                maxLines: 5,
                validator: (v) => v!.isEmpty ? 'Requis' : null,
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: _saveRecipe,
                style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)),
                child: Text(widget.recipe == null ? 'Ajouter' : 'Modifier'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
