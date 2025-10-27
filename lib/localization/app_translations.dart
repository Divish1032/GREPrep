import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AppTranslations extends Translations {
  static final locales = [
    const Locale('en', 'US'),
    const Locale('es', 'ES'),
    // add more here as you extend `keys`
  ];

  static final languageNames = ['English', 'Español'];

  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      // App Info
      'app_name': 'GRE Flashcards',
      'splash_message': 'Build your GRE vocab!',

      // Auth Screens
      'login_title': 'Login to your Account',
      'signup_title': 'Create your Account',
      'profile_completion_title': 'Complete Your Profile',
      'tell_us_about_yourself': 'Tell us about yourself',

      // Form Labels
      'email': 'Email',
      'password': 'Password',
      'confirm_password': 'Confirm Password',
      'username': 'Name',
      'country': 'Country',
      'birth_year': 'Birth Year',
      'gender': 'Gender',
      'native_language': 'Native Language',

      // Form Hints
      'enter_email': 'Enter your email',
      'enter_password': 'Enter your password',
      'confirm_your_password': 'Confirm your password',
      'enter_username': 'Enter your name',
      'select_country': 'Select your country',
      'select_birth_year': 'Select your birth year',
      'select_gender': 'Select your gender',
      'select_native_language': 'Select your native language',

      // Buttons
      'sign_in': 'Sign in',
      'sign_up': 'Sign up',
      'complete_profile': 'Complete Profile',
      'logout': 'Logout',
      'send_reset_link': 'Send Reset Link',
      'back_to_login': 'Back to Login',
      'submit': 'Submit',

      // Validation Messages
      'please_enter_email': 'Please enter your email',
      'please_enter_valid_email': 'Please enter a valid email',
      'please_enter_password': 'Please enter your password',
      'password_min_length': 'Password must be at least 6 characters',
      'please_confirm_password': 'Please confirm your password',
      'passwords_do_not_match': 'Passwords do not match',
      'please_enter_username': 'Please enter your username',
      'username_min_length': 'Username must be at least 3 characters',
      'username_no_spaces': 'Username cannot contain spaces',
      'please_select_country': 'Please select your country',
      'please_select_birth_year': 'Please select your birth year',
      'please_select_gender': 'Please select your gender',
      'please_select_native_language': 'Please select your native language',

      // Social Login
      'or_sign_in_with': 'Or sign in with',
      'or_sign_up_with': 'Or sign up with',

      // Navigation Links
      'dont_have_account': "Don't have an account? ",
      'already_have_account': 'Already have an account? ',

      // Gender Options
      'male': 'Male',
      'female': 'Female',
      'prefer_not_to_say': 'Prefer not to say',

      // Error Messages
      'error_updating_profile': 'Error updating profile: ',
      'password_reset_email_sent':
          'Password reset email sent. Please check your inbox.',
      'unknown_error': 'An unknown error occurred',
      'unexpected_error': 'An unexpected error occurred',

      // Forgot Password
      'forgot_password': 'Forgot Password?',
      'forgot_password_description':
          'Enter your email address and we\'ll send you a link to reset your password.',

      // Navigation
      'home': 'Home',
      'decks': 'Decks',
      'flashcards': 'Flashcards',
      'settings': 'Settings',
      'toggle_theme': 'Toggle Theme',
      'settings_language': 'Language',
    },
    'es_ES': {
      // App Info
      'app_name': 'GRE Flashcards',
      'splash_message': '¡Mejora tu vocabulario GRE!',

      // Auth Screens
      'login_title': 'Iniciar sesión en tu cuenta',
      'signup_title': 'Crear tu cuenta',
      'profile_completion_title': 'Completa tu perfil',
      'tell_us_about_yourself': 'Cuéntanos sobre ti',

      // Form Labels
      'email': 'Correo electrónico',
      'password': 'Contraseña',
      'confirm_password': 'Confirmar contraseña',
      'username': 'Nombre',
      'country': 'País',
      'birth_year': 'Año de nacimiento',
      'gender': 'Género',
      'native_language': 'Idioma nativo',

      // Form Hints
      'enter_email': 'Ingresa tu correo electrónico',
      'enter_password': 'Ingresa tu contraseña',
      'confirm_your_password': 'Confirma tu contraseña',
      'enter_username': 'Ingresa tu nombre',
      'select_country': 'Selecciona tu país',
      'select_birth_year': 'Selecciona tu año de nacimiento',
      'select_gender': 'Selecciona tu género',
      'select_native_language': 'Selecciona tu idioma nativo',

      // Buttons
      'sign_in': 'Iniciar sesión',
      'sign_up': 'Registrarse',
      'complete_profile': 'Completar perfil',
      'logout': 'Cerrar sesión',
      'send_reset_link': 'Enviar enlace de restablecimiento',
      'back_to_login': 'Volver al inicio de sesión',
      'submit': 'Enviar',

      // Validation Messages
      'please_enter_email': 'Por favor ingresa tu correo electrónico',
      'please_enter_valid_email':
          'Por favor ingresa un correo electrónico válido',
      'please_enter_password': 'Por favor ingresa tu contraseña',
      'password_min_length': 'La contraseña debe tener al menos 6 caracteres',
      'please_confirm_password': 'Por favor confirma tu contraseña',
      'passwords_do_not_match': 'Las contraseñas no coinciden',
      'please_enter_username': 'Por favor ingresa tu nombre de usuario',
      'username_min_length':
          'El nombre de usuario debe tener al menos 3 caracteres',
      'username_no_spaces': 'El nombre de usuario no puede contener espacios',
      'please_select_country': 'Por favor selecciona tu país',
      'please_select_birth_year': 'Por favor selecciona tu año de nacimiento',
      'please_select_gender': 'Por favor selecciona tu género',
      'please_select_native_language': 'Por favor selecciona tu idioma nativo',

      // Social Login
      'or_sign_in_with': 'O inicia sesión con',
      'or_sign_up_with': 'O regístrate con',

      // Navigation Links
      'dont_have_account': '¿No tienes una cuenta? ',
      'already_have_account': '¿Ya tienes una cuenta? ',

      // Gender Options
      'male': 'Masculino',
      'female': 'Femenino',
      'prefer_not_to_say': 'Prefiero no decirlo',

      // Error Messages
      'error_updating_profile': 'Error al actualizar el perfil: ',
      'password_reset_email_sent':
          'Correo de restablecimiento de contraseña enviado. Por favor revisa tu bandeja de entrada.',
      'unknown_error': 'Ocurrió un error desconocido',
      'unexpected_error': 'Ocurrió un error inesperado',

      // Forgot Password
      'forgot_password': '¿Olvidaste tu contraseña?',
      'forgot_password_description':
          'Ingresa tu correo electrónico y te enviaremos un enlace para restablecer tu contraseña.',

      // Navigation
      'home': 'Inicio',
      'decks': 'Barajas',
      'flashcards': 'Tarjetas',
      'settings': 'Configuración',
      'toggle_theme': 'Cambiar tema',
      'settings_language': 'Idioma',
    },
    // add more locales here …
  };
}
