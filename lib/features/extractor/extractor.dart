import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/models/note.dart';
import '../../core/services/ocr_service.dart';
import '../../core/services/storage_service.dart';
import '../../core/theme/app_colors.dart';

class ExtractorPage extends StatefulWidget {
  final File imageFile;

  const ExtractorPage({super.key, required this.imageFile});

  @override
  State<ExtractorPage> createState() => _ExtractorPageState();
}

class _ExtractorPageState extends State<ExtractorPage> {
  final OcrService _ocrService = OcrService();
  final StorageService _storageService = StorageService();
  final TextEditingController _textController = TextEditingController();

  bool _isProcessing = true;
  String _title = 'Untitled Note';

  @override
  void initState() {
    super.initState();
    _extractText();
  }

  Future<void> _extractText() async {
    try {
      final text = await _ocrService.extractText(widget.imageFile);
      setState(() {
        _textController.text = text;
        _title = _generateTitle(text);
        _isProcessing = false;
      });
    } catch (e) {
      setState(() => _isProcessing = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to extract text: $e'),
            backgroundColor: AppColors.danger,
          ),
        );
      }
    }
  }

  String _generateTitle(String text) {
    if (text.isEmpty) return 'Untitled Note';
    final firstLine = text.split('\n').first.trim();
    if (firstLine.length > 40) return '${firstLine.substring(0, 40)}...';
    return firstLine.isEmpty ? 'Untitled Note' : firstLine;
  }

  Future<void> _saveNote() async {
    final content = _textController.text.trim();
    if (content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cannot save an empty note'),
          backgroundColor: AppColors.danger,
        ),
      );
      return;
    }

    final note = Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _title,
      content: content,
      createdAt: DateTime.now(),
    );

    await _storageService.saveNote(note);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Note saved!'),
          backgroundColor: AppColors.primary,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _ocrService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('MMM d, yyyy').format(DateTime.now());
    final charCount = _textController.text.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Note Extracted'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isProcessing
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(color: AppColors.primary),
                  SizedBox(height: 16),
                  Text('Extracting text...',
                      style: TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image preview
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Container(
                      height: 160,
                      width: double.infinity,
                      color: AppColors.cardDark,
                      child: Image.file(
                        widget.imageFile,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Title
                  Text(
                    _title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$dateStr | $charCount characters',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white54,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Editable text
                  Expanded(
                    child: TextField(
                      controller: _textController,
                      maxLines: null,
                      expands: true,
                      style: const TextStyle(color: Colors.white),
                      onChanged: (_) => setState(() {
                        _title = _generateTitle(_textController.text);
                      }),
                      decoration: const InputDecoration(
                        hintText: 'Extracted text will appear here...',
                        hintStyle: TextStyle(color: Colors.white54),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
      floatingActionButton: _isProcessing
          ? null
          : FloatingActionButton(
              onPressed: _saveNote,
              backgroundColor: AppColors.primary,
              child: const Icon(Icons.check),
            ),
    );
  }
}