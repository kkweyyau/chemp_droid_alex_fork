



import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nuikit/models/onboarding_model.dart';
import 'package:nuikit/nuikit.dart';
import 'package:nuikit/widgets/custom_field_widget.dart';
import 'package:nuikit/widgets/custominput_widget.dart';
import 'package:nuikit/widgets/phone_field_widget.dart';
import 'package:nuikit/widgets/password_field_widget.dart';

import '../page_route/page_route.dart';



@RoutePage()
class CreateAccountScreen extends StatelessWidget{
  CreateAccountScreen({super.key});

  late final TextEditingController? controller;

  //-------------Данные для подставлеиня-------------------------------------
  final formdata = OnboardingModel(
      text_title: 'Create Account',
      text_desc: 'Hi, kindly fill in the form to proceed combat',
      button_widget: Container(
        width: 224,
        height: 58,
        child: ElevatedButton(onPressed: (){},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.Accent,
              foregroundColor: AppColors.White,
              //
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 16.0
              ),
              elevation: 0,
            ),
            child: Text(
                'Let’s Combat!',
                style: AppTypography.NormalPoppins.copyWith(color: AppColors.White)
            )
        ),
      ),
      picture_path: 'packages/nuikit/assets/images/4.png'
  );





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //------Для скролла странички--------
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //---------------------Картинка--------------------------------
              Padding(
                padding: EdgeInsetsGeometry.only(
                    top: 78.0
                ),
                child: Image.asset(formdata.picture_path),
              ),
              //-------------------Текст розовый-------------------------------------
              Padding(
                padding: EdgeInsetsGeometry.only(
                  top: 40.0,
                  left: 52,
                ),
                child: Text(
                    formdata.text_title,
                    textAlign: TextAlign.center,
                    style: AppTypography.TittlePoppins
                ),
              ),
              //-----------Текст верхний черный---------------------------------
              Padding(
                padding: EdgeInsetsGeometry.only(
                  top: 40.0,
                  left: 52,
                ),
                child: Text(
                    formdata.text_desc,
                    textAlign: TextAlign.center,
                    style: AppTypography.Caption2_Regular
                ),
              ),
              //------------Поле Имя---------------------------------------
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsetsGeometry.only(
                      left: 52,
                      top: 24,
                      right: 60
                  ),
                  child: CustomFieldWidget(
                      text_hint: 'Full Name',
                      controller: TextEditingController()
                  ),
                ),
              ),
              //-----------Поле юзернейм-------------------------------------------
              Padding(
                padding: EdgeInsetsGeometry.only(
                    left: 52,
                    top: 24,
                    right: 60
                ),
                child: CustomFieldWidget(
                    text_hint: 'User Name',
                    controller: TextEditingController()
                ),
              ),
              //--------Номер телефона---------------------------------------------
              Padding(
                  padding: EdgeInsetsGeometry.only(
                      left: 52,
                      top: 24,
                      right: 60
                  ),
                  child: PhoneFieldModel(
                    phoneController: TextEditingController(),
                    regController: TextEditingController(),
                    phoneWight: 33,
                    phoneRegWight: 210)
              ),
              //-------Пароль----------------------------------------------
              Padding(
                  padding: EdgeInsetsGeometry.only(
                      left: 52,
                      top: 24,
                      right: 60
                  ),
                  child: PasswordFieldwidget(
                      controller: TextEditingController(),
                      hintText: 'Password'
                  )
              ),
              //-------Подтверждение пароля---------------------------------------------------
              Padding(
                  padding: EdgeInsetsGeometry.only(
                      left: 52,
                      top: 24,
                      right: 60
                  ),
                  child: PasswordFieldwidget(
                      controller: TextEditingController(),
                      hintText: 'Confirm Password'
                  )
              ),
              //--------------------Кнопка-----------------------------------
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsetsGeometry.only(
                    top: 40.0,
                    left: 3.0,
                    right: 14.0,
                  ),
                  child: formdata.button_widget,
                ),
              ),
              //-------------------Черный текст внизу----------------------------------
              Center(
                child: Padding(
                  padding: EdgeInsetsGeometry.only(
                    top: 189.0,
                  ),
                  child: Text(
                      'Already have an account?',
                      textAlign: TextAlign.center,
                      style: AppTypography.MainPoppins
                  ),
                ),
              ),
              //----------Текст внизу с подчеркиванием----------------------------
              Center(
                child: Padding(
                  padding: EdgeInsetsGeometry.only(
                    bottom: 36.0,
                    top: 4.0,
                  ),
                  child: TextButton(
                      onPressed: (){context.router.push(LoginRoute());},
                      child: Text(
                        'Login',
                        textAlign: TextAlign.center,
                        style: AppTypography.MainPoppins.copyWith(color: AppColors.Accent),
                      )
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}