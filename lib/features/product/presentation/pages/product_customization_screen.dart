import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:genkart/core/models/product.dart';

class ProductCustomizationScreen extends StatefulWidget {
  final Product product;

  const ProductCustomizationScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductCustomizationScreen> createState() =>
      _ProductCustomizationScreenState();
}

class _ProductCustomizationScreenState extends State<ProductCustomizationScreen> {
  final TextEditingController _textController = TextEditingController();
  String _selectedFont = 'Roboto';
  Color _selectedTextColor = Colors.black;
  File? _selectedImage;
  double _textSize = 24;
  Offset _textPosition = const Offset(100, 100);
  Offset _imagePosition = const Offset(100, 200);
  double _imageScale = 1.0;

  final List<String> _fonts = [
    'Roboto',
    'Poppins',
    'OpenSans',
    'Montserrat',
    'Lato',
  ];

  final List<Color> _colors = [
    Colors.black,
    Colors.white,
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.yellow,
    Colors.purple,
    Colors.orange,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customize Design'),
        actions: [
          TextButton(
            onPressed: _saveCustomization,
            child: const Text('Save'),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Product Preview Area
          Center(
            child: InteractiveViewer(
              child: Stack(
                children: [
                  Image.network(
                    widget.product.imageUrl,
                    fit: BoxFit.contain,
                  ),
                  if (_selectedImage != null)
                    Positioned(
                      left: _imagePosition.dx,
                      top: _imagePosition.dy,
                      child: GestureDetector(
                        onPanUpdate: (details) {
                          setState(() {
                            _imagePosition += details.delta;
                          });
                        },
                        child: Transform.scale(
                          scale: _imageScale,
                          child: Image.file(
                            _selectedImage!,
                            width: 100,
                            height: 100,
                          ),
                        ),
                      ),
                    ),
                  if (_textController.text.isNotEmpty)
                    Positioned(
                      left: _textPosition.dx,
                      top: _textPosition.dy,
                      child: GestureDetector(
                        onPanUpdate: (details) {
                          setState(() {
                            _textPosition += details.delta;
                          });
                        },
                        child: Text(
                          _textController.text,
                          style: TextStyle(
                            fontFamily: _selectedFont,
                            fontSize: _textSize,
                            color: _selectedTextColor,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          // Customization Controls
          DraggableScrollableSheet(
            initialChildSize: 0.35,
            minChildSize: 0.15,
            maxChildSize: 0.8,
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 8),
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Add Text',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: _textController,
                              decoration: const InputDecoration(
                                hintText: 'Enter your text',
                                border: OutlineInputBorder(),
                              ),
                              onChanged: (value) {
                                setState(() {});
                              },
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Font Style',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 40,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: _fonts.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: ChoiceChip(
                                      label: Text(
                                        'Aa',
                                        style: TextStyle(
                                          fontFamily: _fonts[index],
                                        ),
                                      ),
                                      selected: _selectedFont == _fonts[index],
                                      onSelected: (selected) {
                                        if (selected) {
                                          setState(() {
                                            _selectedFont = _fonts[index];
                                          });
                                        }
                                      },
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Text Color',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              height: 40,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: _colors.length,
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _selectedTextColor = _colors[index];
                                      });
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.only(right: 8),
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: _colors[index],
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: _selectedTextColor == _colors[index]
                                              ? Theme.of(context).colorScheme.primary
                                              : Colors.grey,
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Text Size',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Slider(
                              value: _textSize,
                              min: 12,
                              max: 48,
                              divisions: 36,
                              label: _textSize.round().toString(),
                              onChanged: (value) {
                                setState(() {
                                  _textSize = value;
                                });
                              },
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              onPressed: _pickImage,
                              icon: const Icon(Icons.add_photo_alternate),
                              label: const Text('Add Logo/Image'),
                            ),
                            if (_selectedImage != null) ...[
                              const SizedBox(height: 16),
                              Text(
                                'Image Size',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              Slider(
                                value: _imageScale,
                                min: 0.5,
                                max: 2.0,
                                divisions: 30,
                                label: _imageScale.toStringAsFixed(1),
                                onChanged: (value) {
                                  setState(() {
                                    _imageScale = value;
                                  });
                                },
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  void _saveCustomization() {
    // TODO: Save customization and return to product detail
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }
}