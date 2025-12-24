import 'dart:io';


import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/view_model/step_flow_mixin.dart';

import 'package:image_picker/image_picker.dart';

class ListingImagesViewModel extends ViewModel with StepFlowMixin {
  // Image management
  final MutableState<List<File>> _images = MutableState<List<File>>(initialValue: []);
  List<File> get images => _images.value;
  MutableState<List<File>> get imagesState => _images;
  
  // Store pre-populated image URLs for when we need to convert them to Files
  final MutableState<List<String>> _prePopulatedImageUrls = MutableState<List<String>>(initialValue: []);
  
  final ImagePicker _imagePicker = ImagePicker();
  
  // Constants
  static const int minRequiredImages = 3;
  static const int maxAllowedImages = 100;
  
  // Validation
  bool get hasMinimumImages => (_images.value.length + _prePopulatedImageUrls.value.length) >= minRequiredImages;
  bool get hasMaximumImages => (_images.value.length + _prePopulatedImageUrls.value.length) >= maxAllowedImages;
  bool get isValid => hasMinimumImages;
  int get remainingImageSlots => maxAllowedImages - (_images.value.length + _prePopulatedImageUrls.value.length);
  int get totalImageCount => _images.value.length + _prePopulatedImageUrls.value.length;
  
  // Add image from camera
  Future<void> addImageFromCamera() async {
    if (hasMaximumImages) return;
    
    final XFile? pickedFile = await _imagePicker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );
    
    if (pickedFile != null) {
      final File imageFile = File(pickedFile.path);
      _addImage(imageFile);
    }
  }
  
  // Add image from gallery
  Future<void> addImageFromGallery() async {
    if (hasMaximumImages) return;
    
    final XFile? pickedFile = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    
    if (pickedFile != null) {
      final File imageFile = File(pickedFile.path);
      _addImage(imageFile);
    }
  }
  
  // Add multiple images from gallery
  Future<void> addMultipleImagesFromGallery() async {
    if (hasMaximumImages) return;
    
    final List<XFile> pickedFiles = await _imagePicker.pickMultiImage(
      imageQuality: 80,
    );
    
    for (final XFile pickedFile in pickedFiles) {
      if ((_images.value.length + _prePopulatedImageUrls.value.length) >= maxAllowedImages) break;
      final File imageFile = File(pickedFile.path);
      _addImage(imageFile);
    }
  }
  
  // Private method to add image
  void _addImage(File imageFile) {
    if ((_images.value.length + _prePopulatedImageUrls.value.length) < maxAllowedImages) {
      _images.value = [..._images.value, imageFile];
    }
  }
  
  // Remove image
  void removeImage(int index) {
    if (index >= 0 && index < (_images.value.length + _prePopulatedImageUrls.value.length)) {
      if (index < _prePopulatedImageUrls.value.length) {
        // Remove pre-populated URL image
        _removePrePopulatedImage(index);
      } else {
        // Remove File image (offset by pre-populated count)
        final fileIndex = index - _prePopulatedImageUrls.value.length;
        if (fileIndex >= 0 && fileIndex < _images.value.length) {
          final updatedImages = List<File>.from(_images.value);
          updatedImages.removeAt(fileIndex);
          _images.value = updatedImages;
        }
      }
    }
  }

  // Remove pre-populated image by index
  void _removePrePopulatedImage(int index) {
    if (index >= 0 && index < _prePopulatedImageUrls.value.length) {
      final updatedUrls = List<String>.from(_prePopulatedImageUrls.value);
      updatedUrls.removeAt(index);
      _prePopulatedImageUrls.value = updatedUrls;
    }
  }
  
  // Clear all images
  void clearAllImages() {
    _images.value = [];
    _prePopulatedImageUrls.value = [];
  }

  // Clear only pre-populated images
  void clearPrePopulatedImages() {
    _prePopulatedImageUrls.value = [];
  }
  
  // Get current images for saving
  List<File> get currentImages => _images.value;
  
  // Get all images (both File and pre-populated URLs) for display purposes
  List<dynamic> get allImages {
    final List<dynamic> all = [];
    all.addAll(_prePopulatedImageUrls.value); // Add pre-populated URLs first
    all.addAll(_images.value); // Add File images
    return all;
  }

  // Set pre-populated image URLs (called from edit mode)
  void setPrePopulatedImageUrls(List<String> imageUrls) {
    _prePopulatedImageUrls.value = imageUrls;
  }

  // Get pre-populated image URLs
  List<String> get prePopulatedImageUrls => _prePopulatedImageUrls.value;
  
  // Get pre-populated image URLs state for UI observation
  MutableState<List<String>> get prePopulatedImageUrlsState => _prePopulatedImageUrls;
  
  // Check if we have pre-populated images
  bool get hasPrePopulatedImages => _prePopulatedImageUrls.value.isNotEmpty;
}