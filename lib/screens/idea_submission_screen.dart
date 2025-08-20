import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:startup_idea_app1/utils/app_theme.dart';
import '../providers/idea_provider.dart';

class IdeaSubmissionScreen extends StatefulWidget {
  final VoidCallback onIdeaSubmitted;
  const IdeaSubmissionScreen({super.key, required this.onIdeaSubmitted});

  @override
  State<IdeaSubmissionScreen> createState() => _IdeaSubmissionScreenState();
}

class _IdeaSubmissionScreenState extends State<IdeaSubmissionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _taglineController = TextEditingController();
  final _descriptionController = TextEditingController();

  Future<void> _submitIdea() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 20),
              AnimatedTextKit(
                animatedTexts: [
                  WavyAnimatedText('Analyzing Idea...',
                      textStyle: const TextStyle(fontSize: 18)),
                  WavyAnimatedText('Rating Potential...',
                      textStyle: const TextStyle(fontSize: 18)),
                ],
                isRepeatingAnimation: true,
              ),
            ],
          ),
        ),
      ),
    );

    await Future.delayed(const Duration(seconds: 2));

    await context.read<IdeaProvider>().addIdea(
          _nameController.text,
          _taglineController.text,
          _descriptionController.text,
        );

    Navigator.of(context).pop();

    Fluttertoast.showToast(
      msg: "🚀 Your brilliant idea is live!",
      backgroundColor: AppTheme.accentColor,
      textColor: Colors.black,
    );

    _formKey.currentState?.reset();
    _nameController.clear();
    _taglineController.clear();
    _descriptionController.clear();
    widget.onIdeaSubmitted();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Submit Idea'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildTextField(
                  controller: _nameController,
                  label: 'Startup Name',
                  icon: Icons.lightbulb_outline),
              const SizedBox(height: 20),
              _buildTextField(
                  controller: _taglineController,
                  label: 'Tagline',
                  icon: Icons.label_important_outline),
              const SizedBox(height: 20),
              _buildTextField(
                controller: _descriptionController,
                label: 'Description',
                icon: Icons.description_outlined,
                maxLines: 6,
              ),
              const SizedBox(height: 32),
              Container(
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: ElevatedButton.icon(
                  onPressed: _submitIdea,
                  icon: const Icon(Icons.rocket_launch, color: Colors.white),
                  label: const Text('Launch & Get Feedback',
                      style: TextStyle(color: Colors.white, fontSize: 18)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // NEW: Helper method for styled text fields
  TextFormField _buildTextField(
      {required TextEditingController controller,
      required String label,
      required IconData icon,
      int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Theme.of(context).cardTheme.color?.withOpacity(0.5),
      ),
      maxLines: maxLines,
      validator: (value) =>
          value!.trim().isEmpty ? 'This field cannot be empty' : null,
    );
  }
}