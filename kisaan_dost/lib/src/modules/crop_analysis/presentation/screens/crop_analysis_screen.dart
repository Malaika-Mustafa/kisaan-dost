import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../providers/crop_analysis_provider.dart';

class CropAnalysisScreen extends ConsumerStatefulWidget {
  const CropAnalysisScreen({super.key});

  @override
  ConsumerState<CropAnalysisScreen> createState() => _CropAnalysisScreenState();
}

class _CropAnalysisScreenState extends ConsumerState<CropAnalysisScreen> {
  File? imageFile;
  final _questionController = TextEditingController();

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) setState(() => imageFile = File(image.path));
  }

  @override
  Widget build(BuildContext context) {
    final analysisState = ref.watch(cropAnalysisProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Kisaan Dost AI')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (imageFile != null) Image.file(imageFile!, height: 200),
            ElevatedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.photo),
              label: const Text('Pick Image'),
            ),
            TextField(
              controller: _questionController,
              decoration: const InputDecoration(labelText: 'Your Question'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                if (imageFile != null) {
                  ref
                      .read(cropAnalysisProvider.notifier)
                      .analyzeCrop(imageFile!, _questionController.text);
                }
              },
              child: const Text('Analyze Crop'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: analysisState.when(
                data: (result) {
                  if (result == null) {
                    return const Text('Upload an image and ask a question.');
                  }
                  return SingleChildScrollView(
                    child: Text(result.answer ?? 'No answer received.'),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Text('Error: $e'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
