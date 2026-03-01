import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import '../providers/user_provider.dart';
import '../providers/post_provider.dart';
import '../models/post_model.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _contentController = TextEditingController();
  File? _image;
  bool _isGenerating = false;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  Future<void> _generateAIContent() async {
    if (_contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a short prompt first.')),
      );
      return;
    }

    setState(() {
      _isGenerating = true;
    });

    try {
      final gemini = Gemini.instance;
      final result = await gemini.text(
        "Generate a professional LinkedIn post based on this prompt: ${_contentController.text}",
      );
      
      if (!mounted) return;

      if (result?.output != null) {
        setState(() {
          _contentController.text = result!.output!;
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error generating content: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isGenerating = false;
        });
      }
    }
  }

  void _submitPost() {
    if (_contentController.text.isEmpty && _image == null) return;

    final user = context.read<UserProvider>().user;
    if (user == null) return;

    final newPost = PostModel(
      id: DateTime.now().toString(),
      author: user,
      content: _contentController.text,
      imageUrl: _image?.path, // In a real app, you'd upload this to storage
      timestamp: DateTime.now(),
    );

    context.read<PostProvider>().addPost(newPost);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Post'),
        actions: [
          TextButton(
            onPressed: _submitPost,
            child: const Text('Post', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(backgroundImage: NetworkImage(user?.profileImageUrl ?? '')),
                  const SizedBox(width: 10),
                  Text(user?.name ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              TextField(
                controller: _contentController,
                maxLines: null,
                decoration: const InputDecoration(
                  hintText: 'What do you want to talk about?',
                  border: InputBorder.none,
                ),
              ),
              if (_image != null)
                Stack(
                  alignment: Alignment.topRight,
                  children: [
                    Image.file(_image!, width: double.infinity, fit: BoxFit.cover),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => setState(() => _image = null),
                    ),
                  ],
                ),
              const SizedBox(height: 20),
              if (_isGenerating) const CircularProgressIndicator(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          children: [
            IconButton(icon: const Icon(Icons.image), onPressed: _pickImage),
            IconButton(icon: const Icon(Icons.camera_alt), onPressed: () {}),
            const Spacer(),
            TextButton.icon(
              onPressed: _isGenerating ? null : _generateAIContent,
              icon: const Icon(Icons.auto_awesome),
              label: const Text('AI Enhance'),
            ),
          ],
        ),
      ),
    );
  }
}
