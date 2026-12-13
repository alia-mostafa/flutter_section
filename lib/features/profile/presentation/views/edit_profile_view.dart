import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:graduation_project/core/di/di.dart';
import 'package:graduation_project/core/theme/color_manager.dart';
import 'package:graduation_project/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:graduation_project/features/profile/presentation/cubit/profile_state.dart';



class EditProfileView extends StatefulWidget {
  final String name;
  final String email;
  final String? imageUrl;

  const EditProfileView({
    super.key,
    required this.name,
    required this.email,
    this.imageUrl,
  });

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  late final TextEditingController nameController;

  final ImagePicker imagePicker = ImagePicker();

  XFile? selectedImage;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.name,
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  Future<void> pickImage() async {
    final image = await imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 1000,
      maxHeight: 1000,
    );

    if (image == null) return;

    setState(() {
      selectedImage = image;
    });
  }

  Future<void> saveProfile() async {
    final name = nameController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Name cannot be empty'),
        ),
      );
      return;
    }

    await context.read<ProfileCubit>().updateProfile(
          name: name,
          imagePath: selectedImage?.path,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProfileCubit>(),
      child: BlocListener<ProfileCubit, ProfileState>(
        listener: (context, state) {
          state.whenOrNull(
            loaded: (_) {
              if (context.mounted) {
                Navigator.pop(context);
              }
            },
            error: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                ),
              );
            },
          );
        },
        child: Builder(
          builder: (context) {
            return Scaffold(
              backgroundColor: ColorManager.background,
              appBar: AppBar(
                backgroundColor: ColorManager.white,
                elevation: 0,
                centerTitle: true,
                title: const Text(
                  'Edit Profile',
                  style: TextStyle(
                    color: ColorManager.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              body: BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  final isLoading = state.maybeWhen(
                    loading: () => true,
                    orElse: () => false,
                  );

                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _buildProfileImage(),

                        const SizedBox(height: 12),

                        TextButton.icon(
                          onPressed: isLoading
                              ? null
                              : pickImage,
                          icon: const Icon(
                            Icons.camera_alt_outlined,
                          ),
                          label: const Text(
                            'Change Photo',
                          ),
                        ),

                        const SizedBox(height: 30),

                        TextField(
                          controller: nameController,
                          enabled: !isLoading,
                          textInputAction: TextInputAction.done,
                          decoration: const InputDecoration(
                            labelText: 'Full Name',
                            prefixIcon: Icon(
                              Icons.person_outline,
                            ),
                            border: OutlineInputBorder(),
                          ),
                        ),

                        const SizedBox(height: 20),

                        TextField(
                          controller: TextEditingController(
                            text: widget.email,
                          ),
                          enabled: false,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            prefixIcon: Icon(
                              Icons.email_outlined,
                            ),
                            border: OutlineInputBorder(),
                          ),
                        ),

                        const SizedBox(height: 35),

                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: isLoading
                                ? null
                                : saveProfile,
                            child: isLoading
                                ? const SizedBox(
                                    height: 22,
                                    width: 22,
                                    child:
                                        CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text(
                                    'Save Changes',
                                  ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileImage() {
    ImageProvider? imageProvider;

    if (selectedImage != null) {
      imageProvider = FileImage(
        File(selectedImage!.path),
      );
    } else if (widget.imageUrl != null &&
        widget.imageUrl!.isNotEmpty) {
      imageProvider = NetworkImage(
        widget.imageUrl!,
      );
    }

    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        CircleAvatar(
          radius: 60,
          backgroundColor: ColorManager.grey100,
          backgroundImage: imageProvider,
          child: imageProvider == null
              ? const Icon(
                  Icons.person,
                  size: 60,
                  color: ColorManager.grey500,
                )
              : null,
        ),

        GestureDetector(
          onTap: pickImage,
          child: Container(
            padding: const EdgeInsets.all(9),
            decoration: const BoxDecoration(
              color: ColorManager.primary,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.camera_alt,
              size: 20,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}