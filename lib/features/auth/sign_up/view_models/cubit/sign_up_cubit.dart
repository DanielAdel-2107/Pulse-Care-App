import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pulse_care/core/cache/cache_helper.dart';
import 'package:pulse_care/core/di/dependancy_injection.dart';
import 'package:pulse_care/core/network/supabase/auth/sign_up_with_password.dart';
import 'package:pulse_care/core/network/supabase/database/add_data.dart';
import 'package:pulse_care/core/network/supabase/storage/upload_file.dart';
import 'package:pulse_care/features/auth/sign_up/models/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInitial());
  // var
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  File? imageFile;
  bool acceptTerms = false;
  // fun
  toggleTermsAndPolicy() {
    acceptTerms = !acceptTerms;
    emit(ChangeTermsAndPolicy());
  }

  // pick image
  pickUserImage({required ImageSource source}) async {
    try {
      final pickedFile = await ImagePicker().pickImage(source: source);
      if (pickedFile != null) {
        imageFile = File(pickedFile.path);
        emit(PickUserImageSuccess());
      }
    } catch (e) {
      emit(PickUserImageFailure(errorMessage: e.toString()));
    }
  }

  // sign up
  signUp() async {
    if (formKey.currentState!.validate()) {
      try {
        if (acceptTerms == false) {
          emit(AcceptTermsAndPolicy());
          return;
        }
        if (passwordController.text != confirmPasswordController.text) {
          emit(PasswordDontMatch());
          return;
        }
        if (imageFile == null) {
          emit(ImageRequired());
          return;
        }
        emit(SignUpLoading());
        await signUpWithPassword(
          email: emailController.text,
          password: passwordController.text,
        );
        final userId = getIt<SupabaseClient>().auth.currentUser!.id;
        final imageUrl = await uploadFileToSupabaseStorage(
          file: imageFile!,
          pucketName: "users-images",
        );
        await addData(
          tableName: "users",
          data: {
            "id": userId,
            "full_name": nameController.text,
            "email": emailController.text,
            "phone_number": phoneController.text,
            "image": imageUrl,
          },
        );
        await getIt<CacheHelper>().saveUserModel(UserModel(
          id: userId,
          fullName: nameController.text,
          email: emailController.text,
          phoneNumber: phoneController.text,
          image: imageUrl ?? "",
        ));
        emit(SignUpSuccess());
      } catch (e) {
        emit(SignUpFailure(errorMessage: e.toString()));
      }
    }
  }
}
