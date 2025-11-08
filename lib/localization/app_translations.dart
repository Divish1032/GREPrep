import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AppTranslations extends Translations {
  static final locales = [
    const Locale('en', 'US'),
    const Locale('es', 'ES'),
    const Locale('th', 'TH'),
    const Locale('ms', 'MY'),
    const Locale('vi', 'VN'),
    const Locale('bn', 'BD'),
    const Locale('tl', 'PH'),
  ];

  static final languageNames = [
    'English',
    'Español',
    'ไทย',
    'Bahasa Melayu',
    'Tiếng Việt',
    'বাংলা',
    'Filipino',
  ];

  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': _enUS,
    'es_ES': _esES,
    'th_TH': _thTH,
    'ms_MY': _msMY,
    'vi_VN': _viVN,
    'bn_BD': _bnBD,
    'tl_PH': _tlPH,
  };

  // ==================== ENGLISH (US) ====================
  static final Map<String, String> _enUS = {
    // App Info
    'app_name': 'GRE Flashcards',
    'app_title': 'GRE Vocabulary\nFlashcards',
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
    'retry': 'Retry',
    'cancel': 'Cancel',
    'confirm': 'Confirm',
    'yes': 'Yes',
    'reload': 'Reload',
    'update_profile': 'Update Profile',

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

    // Error Messages - Auth
    'error_updating_profile': 'Error updating profile: ',
    'error_loading_profile': 'Error loading profile: ',
    'error_completing_profile': 'Error completing profile: ',
    'password_reset_email_sent': 'Password reset email sent. Please check your inbox.',
    'no_account_found': 'No account found with this email address.',
    'invalid_email_address': 'The email address is not valid.',
    'too_many_attempts': 'Too many attempts. Please try again later.',
    'unknown_error': 'An unknown error occurred',
    'unexpected_error': 'An unexpected error occurred',
    'unexpected_error_try_again': 'An unexpected error occurred. Please try again.',
    'profile_updated_successfully': 'Profile updated successfully',

    // Forgot Password
    'forgot_password': 'Forgot Password?',
    'forgot_password_description': 'Enter your email address and we\'ll send you a link to reset your password.',

    // Navigation
    'home': 'Home',
    'decks': 'Decks',
    'flashcards': 'Flashcards',
    'settings': 'Settings',
    'toggle_theme': 'Toggle Theme',
    'settings_language': 'Language',

    // Home Screen
    'good_morning': 'Good morning',
    'good_afternoon': 'Good afternoon',
    'good_evening': 'Good evening',
    'lets_master_words': 'Let\'s master some words today',
    'stats_total': 'Total',
    'stats_viewed': 'Viewed',
    'stats_learning': 'Learning',
    'stats_mastered': 'Mastered',
    'section_in_progress': 'IN PROGRESS',
    'section_not_started': 'NOT STARTED',
    'section_mastered': 'MASTERED',

    // Resume Learning Card
    'resume_your_practice': 'Resume Your Practice',
    'start_your_practice': 'Start Your Practice',
    'last_studied': 'Last studied @time',
    'complete': 'Complete',
    'continue_learning': 'Continue Learning',
    'x_of_y_words_viewed': '@viewed of @total words viewed',
    'min_left': 'min left',
    'words_mastered_tooltip': 'Words mastered',
    'mastered_x_words': 'Mastered @count words',

    // App Drawer
    'edit_profile': 'Edit Profile',
    'enable_dark_mode': 'Enable dark mode',
    'terms_and_conditions': 'Terms and Conditions',
    'privacy_policy': 'Privacy Policy',
    'contact_us': 'Contact Us',
    'share_app': 'Share App',
    'delete_account': 'Delete Account',
    'version': 'Version 1.0.0',
    'logout_confirm_title': 'Logout',
    'logout_confirm_message': 'Are you sure you want to logout?',
    'delete_account_confirm_title': 'Confirm',
    'delete_account_confirm_message': 'Are you sure you want to delete your account?',
    'share_app_text': 'Check out this awesome GRE flashcard app: https://www.google.com',

    // Flashcards Deck
    'failed_to_load_deck': 'Failed to load deck. Please try again.',
    'reset_deck_confirm_title': 'Confirm',
    'reset_deck_confirm_message': 'Are you sure you want to reset this deck?',
    'progress_overview': 'Progress Overview',
    'todays_session': 'Today\'s Session',
    'deck_breakdown': 'Deck Breakdown',
    'word_categories': 'Word Categories',
    'category_learning': 'Learning',
    'category_reviewing': 'Reviewing',
    'category_mastered': 'Mastered',
    'remaining': 'Remaining',
    'words_label': '@label Words',

    // Flashcard Actions
    'hint': 'Hint',
    'show_meaning': 'Show Meaning',
    'i_didnt_know': 'I Didn\'t Know',
    'i_knew': 'I Knew',
    'flashcard_hint': '💡 Hint',
    'flashcard_show_meaning': 'Show Meaning',
    'flashcard_didnt_know': 'I Didn\'t Know',
    'flashcard_knew': 'I Knew',

    // Flashcard Status
    'status_new': 'New',
    'status_learning': 'Learning',
    'status_reviewing': 'Reviewing',
    'status_mastered': 'Mastered',
    'deck_new': 'New',
    'deck_learning': 'Learning',
    'deck_reviewing': 'Reviewing',
    'deck_mastered': 'Mastered',
    'deck_viewed': 'Viewed',
    'deck_remaining': 'Remaining',

    // SRA Indicators
    'sra_will_be_mastered': 'This word will be mastered!',
    'sra_see_again_soon': 'You\'ll see this again very soon',
    'sra_next_review': 'Next review: ~@position cards',
    'sra_next_review_spacing': 'Next review: ~@position cards (spacing out!)',
    'word_will_be_mastered': 'This word will be mastered!',
    'see_again_very_soon': 'You\'ll see this again very soon',
    'next_review': 'Next review:',
    'cards': 'cards',
    'spacing_out': 'spacing out!',
    'hint_example_sentence': 'Hint - Example Sentence:',
    'hint_try_recall': 'Try to recall the meaning from this context...',
    'try_recall_meaning': 'Try to recall the meaning from this context...',

    // Deck Complete
    'congratulations': 'Congratulations!!!',
    'deck_completed': 'completed',
    'reset_deck': 'Reset Deck',
    'confirm_reset_deck': 'Are you sure you want to reset this deck?',

    // Flashcard Content Labels
    'meaning': 'Meaning',
    'custom_meaning': 'Custom Meaning',
    'examples': 'Examples',
    'words': 'Words',

    // Loading
    'loading_ai_meanings': 'Hang tight! Our AI is crafting personalized meanings just for you.',
    'loading_worth_wait': 'This might take few seconds, but we promise it\'s worth the wait.',
    'ai_crafting_meanings': 'Hang tight! Our AI is crafting personalized meanings just for you.',
    'wait_worth_it': 'This might take few seconds, but we promise it\'s worth the wait.',

    // Countries
    'country_united_states': 'United States',
    'country_united_kingdom': 'United Kingdom',
    'country_canada': 'Canada',
    'country_australia': 'Australia',
    'country_india': 'India',
    'country_china': 'China',
    'country_japan': 'Japan',
    'country_germany': 'Germany',
    'country_france': 'France',
    'country_spain': 'Spain',
    'country_italy': 'Italy',
    'country_brazil': 'Brazil',
    'country_mexico': 'Mexico',
    'country_russia': 'Russia',
    'country_south_korea': 'South Korea',
    'country_thailand': 'Thailand',
    'country_malaysia': 'Malaysia',
    'country_vietnam': 'Vietnam',
    'country_bangladesh': 'Bangladesh',
    'country_philippines': 'Philippines',
    'country_other': 'Other',

    // Languages
    'lang_english': 'English',
    'lang_spanish': 'Spanish',
    'lang_french': 'French',
    'lang_german': 'German',
    'lang_chinese': 'Chinese',
    'lang_japanese': 'Japanese',
    'lang_korean': 'Korean',
    'lang_hindi': 'Hindi',
    'lang_arabic': 'Arabic',
    'lang_russian': 'Russian',
    'lang_portuguese': 'Portuguese',
    'lang_italian': 'Italian',
    'lang_dutch': 'Dutch',
    'lang_turkish': 'Turkish',
    'lang_thai': 'Thai',
    'lang_malay': 'Malay',
    'lang_vietnamese': 'Vietnamese',
    'lang_bengali': 'Bengali',
    'lang_filipino': 'Filipino',
    'lang_other': 'Other',
  };

  // ==================== SPANISH (ES) ====================
  static final Map<String, String> _esES = {
    // App Info
    'app_name': 'GRE Flashcards',
    'app_title': 'GRE Vocabulary\nFlashcards',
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
    'retry': 'Reintentar',
    'cancel': 'Cancelar',
    'confirm': 'Confirmar',
    'yes': 'Sí',
    'reload': 'Recargar',
    'update_profile': 'Actualizar perfil',

    // Validation Messages
    'please_enter_email': 'Por favor ingresa tu correo electrónico',
    'please_enter_valid_email': 'Por favor ingresa un correo electrónico válido',
    'please_enter_password': 'Por favor ingresa tu contraseña',
    'password_min_length': 'La contraseña debe tener al menos 6 caracteres',
    'please_confirm_password': 'Por favor confirma tu contraseña',
    'passwords_do_not_match': 'Las contraseñas no coinciden',
    'please_enter_username': 'Por favor ingresa tu nombre de usuario',
    'username_min_length': 'El nombre de usuario debe tener al menos 3 caracteres',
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

    // Error Messages - Auth
    'error_updating_profile': 'Error al actualizar el perfil: ',
    'error_loading_profile': 'Error al cargar el perfil: ',
    'error_completing_profile': 'Error al completar el perfil: ',
    'password_reset_email_sent': 'Correo de restablecimiento de contraseña enviado. Por favor revisa tu bandeja de entrada.',
    'no_account_found': 'No se encontró ninguna cuenta con esta dirección de correo electrónico.',
    'invalid_email_address': 'La dirección de correo electrónico no es válida.',
    'too_many_attempts': 'Demasiados intentos. Por favor, inténtelo de nuevo más tarde.',
    'unknown_error': 'Ocurrió un error desconocido',
    'unexpected_error': 'Ocurrió un error inesperado',
    'unexpected_error_try_again': 'Ocurrió un error inesperado. Por favor, inténtalo de nuevo.',
    'profile_updated_successfully': 'Perfil actualizado exitosamente',

    // Forgot Password
    'forgot_password': '¿Olvidaste tu contraseña?',
    'forgot_password_description': 'Ingresa tu correo electrónico y te enviaremos un enlace para restablecer tu contraseña.',

    // Navigation
    'home': 'Inicio',
    'decks': 'Barajas',
    'flashcards': 'Tarjetas',
    'settings': 'Configuración',
    'toggle_theme': 'Cambiar tema',
    'settings_language': 'Idioma',

    // Home Screen
    'good_morning': 'Buenos días',
    'good_afternoon': 'Buenas tardes',
    'good_evening': 'Buenas noches',
    'lets_master_words': 'Dominemos algunas palabras hoy',
    'stats_total': 'Total',
    'stats_viewed': 'Visto',
    'stats_learning': 'Aprendiendo',
    'stats_mastered': 'Dominado',
    'section_in_progress': 'EN PROGRESO',
    'section_not_started': 'NO INICIADO',
    'section_mastered': 'DOMINADO',

    // Resume Learning Card
    'resume_your_practice': 'Continúa tu práctica',
    'start_your_practice': 'Comienza tu práctica',
    'last_studied': 'Último estudio @time',
    'complete': 'Completo',
    'continue_learning': 'Continuar aprendiendo',
    'x_of_y_words_viewed': '@viewed de @total palabras vistas',
    'min_left': 'min restantes',
    'words_mastered_tooltip': 'Palabras dominadas',
    'mastered_x_words': 'Dominado @count palabras',

    // App Drawer
    'edit_profile': 'Editar perfil',
    'enable_dark_mode': 'Activar modo oscuro',
    'terms_and_conditions': 'Términos y condiciones',
    'privacy_policy': 'Política de privacidad',
    'contact_us': 'Contáctenos',
    'share_app': 'Compartir aplicación',
    'delete_account': 'Eliminar cuenta',
    'version': 'Versión 1.0.0',
    'logout_confirm_title': 'Cerrar sesión',
    'logout_confirm_message': '¿Estás seguro de que quieres cerrar sesión?',
    'delete_account_confirm_title': 'Confirmar',
    'delete_account_confirm_message': '¿Estás seguro de que quieres eliminar tu cuenta?',
    'share_app_text': 'Mira esta increíble aplicación de flashcards GRE: https://www.google.com',

    // Flashcards Deck
    'failed_to_load_deck': 'No se pudo cargar la baraja. Por favor, inténtalo de nuevo.',
    'reset_deck_confirm_title': 'Confirmar',
    'reset_deck_confirm_message': '¿Estás seguro de que quieres reiniciar esta baraja?',
    'progress_overview': 'Resumen del progreso',
    'todays_session': 'Sesión de hoy',
    'deck_breakdown': 'Desglose de la baraja',
    'word_categories': 'Categorías de palabras',
    'category_learning': 'Aprendiendo',
    'category_reviewing': 'Repasando',
    'category_mastered': 'Dominado',
    'remaining': 'Restante',
    'words_label': '@label palabras',

    // Flashcard Actions
    'hint': 'Pista',
    'show_meaning': 'Mostrar significado',
    'i_didnt_know': 'No lo sabía',
    'i_knew': 'Lo sabía',
    'flashcard_hint': '💡 Pista',
    'flashcard_show_meaning': 'Mostrar significado',
    'flashcard_didnt_know': 'No lo sabía',
    'flashcard_knew': 'Lo sabía',

    // Flashcard Status
    'status_new': 'Nuevo',
    'status_learning': 'Aprendiendo',
    'status_reviewing': 'Repasando',
    'status_mastered': 'Dominado',
    'deck_new': 'Nuevo',
    'deck_learning': 'Aprendiendo',
    'deck_reviewing': 'Repasando',
    'deck_mastered': 'Dominado',
    'deck_viewed': 'Visto',
    'deck_remaining': 'Restante',

    // SRA Indicators
    'sra_will_be_mastered': '¡Esta palabra será dominada!',
    'sra_see_again_soon': 'Verás esto de nuevo muy pronto',
    'sra_next_review': 'Próxima revisión: ~@position tarjetas',
    'sra_next_review_spacing': 'Próxima revisión: ~@position tarjetas (espaciando!)',
    'word_will_be_mastered': '¡Esta palabra será dominada!',
    'see_again_very_soon': 'Verás esto de nuevo muy pronto',
    'next_review': 'Próxima revisión:',
    'cards': 'tarjetas',
    'spacing_out': '¡espaciando!',
    'hint_example_sentence': 'Pista - Oración de ejemplo:',
    'hint_try_recall': 'Intenta recordar el significado de este contexto...',
    'try_recall_meaning': 'Intenta recordar el significado de este contexto...',

    // Deck Complete
    'congratulations': '¡¡¡Felicitaciones!!!',
    'deck_completed': 'completado',
    'reset_deck': 'Reiniciar baraja',
    'confirm_reset_deck': '¿Estás seguro de que quieres reiniciar esta baraja?',

    // Flashcard Content Labels
    'meaning': 'Significado',
    'custom_meaning': 'Significado personalizado',
    'examples': 'Ejemplos',
    'words': 'Palabras',

    // Loading
    'loading_ai_meanings': '¡Espera! Nuestra IA está creando significados personalizados solo para ti.',
    'loading_worth_wait': 'Esto puede tomar unos segundos, pero prometemos que vale la pena la espera.',
    'ai_crafting_meanings': '¡Espera! Nuestra IA está creando significados personalizados solo para ti.',
    'wait_worth_it': 'Esto puede tomar unos segundos, pero prometemos que vale la pena la espera.',

    // Countries
    'country_united_states': 'Estados Unidos',
    'country_united_kingdom': 'Reino Unido',
    'country_canada': 'Canadá',
    'country_australia': 'Australia',
    'country_india': 'India',
    'country_china': 'China',
    'country_japan': 'Japón',
    'country_germany': 'Alemania',
    'country_france': 'Francia',
    'country_spain': 'España',
    'country_italy': 'Italia',
    'country_brazil': 'Brasil',
    'country_mexico': 'México',
    'country_russia': 'Rusia',
    'country_south_korea': 'Corea del Sur',
    'country_thailand': 'Tailandia',
    'country_malaysia': 'Malasia',
    'country_vietnam': 'Vietnam',
    'country_bangladesh': 'Bangladesh',
    'country_philippines': 'Filipinas',
    'country_other': 'Otro',

    // Languages
    'lang_english': 'Inglés',
    'lang_spanish': 'Español',
    'lang_french': 'Francés',
    'lang_german': 'Alemán',
    'lang_chinese': 'Chino',
    'lang_japanese': 'Japonés',
    'lang_korean': 'Coreano',
    'lang_hindi': 'Hindi',
    'lang_arabic': 'Árabe',
    'lang_russian': 'Ruso',
    'lang_portuguese': 'Portugués',
    'lang_italian': 'Italiano',
    'lang_dutch': 'Holandés',
    'lang_turkish': 'Turco',
    'lang_thai': 'Tailandés',
    'lang_malay': 'Malayo',
    'lang_vietnamese': 'Vietnamita',
    'lang_bengali': 'Bengalí',
    'lang_filipino': 'Filipino',
    'lang_other': 'Otro',
  };

  // ==================== THAI (TH) ====================
  static final Map<String, String> _thTH = {
    // App Info
    'app_name': 'GRE Flashcards',
    'app_title': 'GRE Vocabulary\nFlashcards',
    'splash_message': 'สร้างคำศัพท์ GRE ของคุณ!',

    // Auth Screens
    'login_title': 'เข้าสู่ระบบบัญชีของคุณ',
    'signup_title': 'สร้างบัญชีของคุณ',
    'profile_completion_title': 'กรอกข้อมูลโปรไฟล์ของคุณ',
    'tell_us_about_yourself': 'บอกเราเกี่ยวกับตัวคุณ',

    // Form Labels
    'email': 'อีเมล',
    'password': 'รหัสผ่าน',
    'confirm_password': 'ยืนยันรหัสผ่าน',
    'username': 'ชื่อ',
    'country': 'ประเทศ',
    'birth_year': 'ปีเกิด',
    'gender': 'เพศ',
    'native_language': 'ภาษาแม่',

    // Form Hints
    'enter_email': 'กรอกอีเมลของคุณ',
    'enter_password': 'กรอกรหัสผ่านของคุณ',
    'confirm_your_password': 'ยืนยันรหัสผ่านของคุณ',
    'enter_username': 'กรอกชื่อของคุณ',
    'select_country': 'เลือกประเทศของคุณ',
    'select_birth_year': 'เลือกปีเกิดของคุณ',
    'select_gender': 'เลือกเพศของคุณ',
    'select_native_language': 'เลือกภาษาแม่ของคุณ',

    // Buttons
    'sign_in': 'เข้าสู่ระบบ',
    'sign_up': 'สมัครสมาชิก',
    'complete_profile': 'กรอกข้อมูลโปรไฟล์',
    'logout': 'ออกจากระบบ',
    'send_reset_link': 'ส่งลิงก์รีเซ็ต',
    'back_to_login': 'กลับไปที่หน้าเข้าสู่ระบบ',
    'submit': 'ส่ง',
    'retry': 'ลองใหม่',
    'cancel': 'ยกเลิก',
    'confirm': 'ยืนยัน',
    'yes': 'ใช่',
    'reload': 'โหลดใหม่',
    'update_profile': 'อัปเดตโปรไฟล์',

    // Validation Messages
    'please_enter_email': 'กรุณากรอกอีเมลของคุณ',
    'please_enter_valid_email': 'กรุณากรอกอีเมลที่ถูกต้อง',
    'please_enter_password': 'กรุณากรอกรหัสผ่านของคุณ',
    'password_min_length': 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร',
    'please_confirm_password': 'กรุณายืนยันรหัสผ่านของคุณ',
    'passwords_do_not_match': 'รหัสผ่านไม่ตรงกัน',
    'please_enter_username': 'กรุณากรอกชื่อผู้ใช้ของคุณ',
    'username_min_length': 'ชื่อผู้ใช้ต้องมีอย่างน้อย 3 ตัวอักษร',
    'username_no_spaces': 'ชื่อผู้ใช้ไม่สามารถมีช่องว่างได้',
    'please_select_country': 'กรุณาเลือกประเทศของคุณ',
    'please_select_birth_year': 'กรุณาเลือกปีเกิดของคุณ',
    'please_select_gender': 'กรุณาเลือกเพศของคุณ',
    'please_select_native_language': 'กรุณาเลือกภาษาแม่ของคุณ',

    // Social Login
    'or_sign_in_with': 'หรือเข้าสู่ระบบด้วย',
    'or_sign_up_with': 'หรือสมัครสมาชิกด้วย',

    // Navigation Links
    'dont_have_account': 'ยังไม่มีบัญชี? ',
    'already_have_account': 'มีบัญชีอยู่แล้ว? ',

    // Gender Options
    'male': 'ชาย',
    'female': 'หญิง',
    'prefer_not_to_say': 'ไม่ต้องการระบุ',

    // Error Messages - Auth
    'error_updating_profile': 'เกิดข้อผิดพลาดในการอัปเดตโปรไฟล์: ',
    'error_loading_profile': 'เกิดข้อผิดพลาดในการโหลดโปรไฟล์: ',
    'error_completing_profile': 'เกิดข้อผิดพลาดในการกรอกข้อมูลโปรไฟล์: ',
    'password_reset_email_sent': 'ส่งอีเมลรีเซ็ตรหัสผ่านแล้ว กรุณาตรวจสอบกล่องจดหมายของคุณ',
    'no_account_found': 'ไม่พบบัญชีที่มีอีเมลนี้',
    'invalid_email_address': 'อีเมลไม่ถูกต้อง',
    'too_many_attempts': 'พยายามหลายครั้งเกินไป กรุณาลองใหม่ภายหลัง',
    'unknown_error': 'เกิดข้อผิดพลาดที่ไม่ทราบสาเหตุ',
    'unexpected_error': 'เกิดข้อผิดพลาดที่ไม่คาดคิด',
    'unexpected_error_try_again': 'เกิดข้อผิดพลาดที่ไม่คาดคิด กรุณาลองใหม่อีกครั้ง',
    'profile_updated_successfully': 'อัปเดตโปรไฟล์สำเร็จแล้ว',

    // Forgot Password
    'forgot_password': 'ลืมรหัสผ่าน?',
    'forgot_password_description': 'กรอกอีเมลของคุณและเราจะส่งลิงก์สำหรับรีเซ็ตรหัสผ่านให้คุณ',

    // Navigation
    'home': 'หน้าแรก',
    'decks': 'สำรับการ์ด',
    'flashcards': 'การ์ดคำศัพท์',
    'settings': 'การตั้งค่า',
    'toggle_theme': 'เปลี่ยนธีม',
    'settings_language': 'ภาษา',

    // Home Screen
    'good_morning': 'สวัสดีตอนเช้า',
    'good_afternoon': 'สวัสดีตอนบ่าย',
    'good_evening': 'สวัสดีตอนเย็น',
    'lets_master_words': 'มาเรียนรู้คำศัพท์กันวันนี้',
    'stats_total': 'ทั้งหมด',
    'stats_viewed': 'ดูแล้ว',
    'stats_learning': 'กำลังเรียน',
    'stats_mastered': 'เชี่ยวชาญแล้ว',
    'section_in_progress': 'กำลังดำเนินการ',
    'section_not_started': 'ยังไม่เริ่ม',
    'section_mastered': 'เชี่ยวชาญแล้ว',

    // Resume Learning Card
    'resume_your_practice': 'เรียนต่อ',
    'start_your_practice': 'เริ่มเรียน',
    'last_studied': 'เรียนล่าสุด @time',
    'complete': 'สำเร็จ',
    'continue_learning': 'เรียนต่อ',
    'x_of_y_words_viewed': 'ดูแล้ว @viewed จาก @total คำศัพท์',
    'min_left': 'นาทีที่เหลือ',
    'words_mastered_tooltip': 'คำศัพท์ที่เชี่ยวชาญ',
    'mastered_x_words': 'เชี่ยวชาญแล้ว @count คำศัพท์',

    // App Drawer
    'edit_profile': 'แก้ไขโปรไฟล์',
    'enable_dark_mode': 'เปิดใช้งานโหมดมืด',
    'terms_and_conditions': 'ข้อกำหนดและเงื่อนไข',
    'privacy_policy': 'นโยบายความเป็นส่วนตัว',
    'contact_us': 'ติดต่อเรา',
    'share_app': 'แชร์แอป',
    'delete_account': 'ลบบัญชี',
    'version': 'เวอร์ชัน 1.0.0',
    'logout_confirm_title': 'ออกจากระบบ',
    'logout_confirm_message': 'คุณแน่ใจหรือว่าต้องการออกจากระบบ?',
    'delete_account_confirm_title': 'ยืนยัน',
    'delete_account_confirm_message': 'คุณแน่ใจหรือว่าต้องการลบบัญชีของคุณ?',
    'share_app_text': 'ลองใช้แอป GRE flashcard ที่ยอดเยี่ยมนี้: https://www.google.com',

    // Flashcards Deck
    'failed_to_load_deck': 'ไม่สามารถโหลดสำรับการ์ดได้ กรุณาลองใหม่อีกครั้ง',
    'reset_deck_confirm_title': 'ยืนยัน',
    'reset_deck_confirm_message': 'คุณแน่ใจหรือว่าต้องการรีเซ็ตสำรับการ์ดนี้?',
    'progress_overview': 'ภาพรวมความคืบหน้า',
    'todays_session': 'เซสชันวันนี้',
    'deck_breakdown': 'รายละเอียดสำรับการ์ด',
    'word_categories': 'หมวดหมู่คำศัพท์',
    'category_learning': 'กำลังเรียน',
    'category_reviewing': 'กำลังทบทวน',
    'category_mastered': 'เชี่ยวชาญแล้ว',
    'remaining': 'ที่เหลือ',
    'words_label': '@label คำศัพท์',

    // Flashcard Actions
    'hint': 'คำใบ้',
    'show_meaning': 'แสดงความหมาย',
    'i_didnt_know': 'ไม่รู้',
    'i_knew': 'รู้แล้ว',
    'flashcard_hint': '💡 คำใบ้',
    'flashcard_show_meaning': 'แสดงความหมาย',
    'flashcard_didnt_know': 'ไม่รู้',
    'flashcard_knew': 'รู้แล้ว',

    // Flashcard Status
    'status_new': 'ใหม่',
    'status_learning': 'กำลังเรียน',
    'status_reviewing': 'กำลังทบทวน',
    'status_mastered': 'เชี่ยวชาญแล้ว',
    'deck_new': 'ใหม่',
    'deck_learning': 'กำลังเรียน',
    'deck_reviewing': 'กำลังทบทวน',
    'deck_mastered': 'เชี่ยวชาญแล้ว',
    'deck_viewed': 'ดูแล้ว',
    'deck_remaining': 'ที่เหลือ',

    // SRA Indicators
    'sra_will_be_mastered': 'คำนี้จะถูกเรียนรู้อย่างเชี่ยวชาญ!',
    'sra_see_again_soon': 'คุณจะเห็นคำนี้อีกในไม่ช้า',
    'sra_next_review': 'ทบทวนครั้งถัดไป: ประมาณ @position การ์ด',
    'sra_next_review_spacing': 'ทบทวนครั้งถัดไป: ประมาณ @position การ์ด (กำลังเว้นระยะ!)',
    'word_will_be_mastered': 'คำนี้จะถูกเรียนรู้อย่างเชี่ยวชาญ!',
    'see_again_very_soon': 'คุณจะเห็นคำนี้อีกในไม่ช้า',
    'next_review': 'ทบทวนครั้งถัดไป:',
    'cards': 'การ์ด',
    'spacing_out': 'กำลังเว้นระยะ!',
    'hint_example_sentence': 'คำใบ้ - ประโยคตัวอย่าง:',
    'hint_try_recall': 'ลองนึกถึงความหมายจากบริบทนี้...',
    'try_recall_meaning': 'ลองนึกถึงความหมายจากบริบทนี้...',

    // Deck Complete
    'congratulations': 'ยินดีด้วย!!!',
    'deck_completed': 'เสร็จสิ้นแล้ว',
    'reset_deck': 'รีเซ็ตสำรับการ์ด',
    'confirm_reset_deck': 'คุณแน่ใจหรือว่าต้องการรีเซ็ตสำรับการ์ดนี้?',

    // Flashcard Content Labels
    'meaning': 'ความหมาย',
    'custom_meaning': 'ความหมายที่กำหนดเอง',
    'examples': 'ตัวอย่าง',
    'words': 'คำศัพท์',

    // Loading
    'loading_ai_meanings': 'กรุณารอสักครู่! AI กำลังสร้างความหมายที่เหมาะกับคุณโดยเฉพาะ',
    'loading_worth_wait': 'อาจใช้เวลาสักครู่ แต่เราสัญญาว่าคุ้มค่าที่รอ',
    'ai_crafting_meanings': 'กรุณารอสักครู่! AI กำลังสร้างความหมายที่เหมาะกับคุณโดยเฉพาะ',
    'wait_worth_it': 'อาจใช้เวลาสักครู่ แต่เราสัญญาว่าคุ้มค่าที่รอ',

    // Countries
    'country_united_states': 'สหรัฐอเมริกา',
    'country_united_kingdom': 'สหราชอาณาจักร',
    'country_canada': 'แคนาดา',
    'country_australia': 'ออสเตรเลีย',
    'country_india': 'อินเดีย',
    'country_china': 'จีน',
    'country_japan': 'ญี่ปุ่น',
    'country_germany': 'เยอรมนี',
    'country_france': 'ฝรั่งเศส',
    'country_spain': 'สเปน',
    'country_italy': 'อิตาลี',
    'country_brazil': 'บราซิล',
    'country_mexico': 'เม็กซิโก',
    'country_russia': 'รัสเซีย',
    'country_south_korea': 'เกาหลีใต้',
    'country_thailand': 'ไทย',
    'country_malaysia': 'มาเลเซีย',
    'country_vietnam': 'เวียดนาม',
    'country_bangladesh': 'บังกลาเทศ',
    'country_philippines': 'ฟิลิปปินส์',
    'country_other': 'อื่นๆ',

    // Languages
    'lang_english': 'อังกฤษ',
    'lang_spanish': 'สเปน',
    'lang_french': 'ฝรั่งเศส',
    'lang_german': 'เยอรมัน',
    'lang_chinese': 'จีน',
    'lang_japanese': 'ญี่ปุ่น',
    'lang_korean': 'เกาหลี',
    'lang_hindi': 'ฮินดี',
    'lang_arabic': 'อารบิก',
    'lang_russian': 'รัสเซีย',
    'lang_portuguese': 'โปรตุเกส',
    'lang_italian': 'อิตาลี',
    'lang_dutch': 'ดัตช์',
    'lang_turkish': 'ตุรกี',
    'lang_thai': 'ไทย',
    'lang_malay': 'มลายู',
    'lang_vietnamese': 'เวียดนาม',
    'lang_bengali': 'เบงกาลี',
    'lang_filipino': 'ฟิลิปปินส์',
    'lang_other': 'อื่นๆ',
  };

  // ==================== MALAY (MS) ====================
  static final Map<String, String> _msMY = {
    // App Info
    'app_name': 'GRE Flashcards',
    'app_title': 'GRE Vocabulary\nFlashcards',
    'splash_message': 'Bina perbendaharaan kata GRE anda!',

    // Auth Screens
    'login_title': 'Log masuk ke Akaun anda',
    'signup_title': 'Cipta Akaun anda',
    'profile_completion_title': 'Lengkapkan Profil Anda',
    'tell_us_about_yourself': 'Beritahu kami tentang diri anda',

    // Form Labels
    'email': 'E-mel',
    'password': 'Kata laluan',
    'confirm_password': 'Sahkan kata laluan',
    'username': 'Nama',
    'country': 'Negara',
    'birth_year': 'Tahun lahir',
    'gender': 'Jantina',
    'native_language': 'Bahasa ibunda',

    // Form Hints
    'enter_email': 'Masukkan e-mel anda',
    'enter_password': 'Masukkan kata laluan anda',
    'confirm_your_password': 'Sahkan kata laluan anda',
    'enter_username': 'Masukkan nama anda',
    'select_country': 'Pilih negara anda',
    'select_birth_year': 'Pilih tahun lahir anda',
    'select_gender': 'Pilih jantina anda',
    'select_native_language': 'Pilih bahasa ibunda anda',

    // Buttons
    'sign_in': 'Log masuk',
    'sign_up': 'Daftar',
    'complete_profile': 'Lengkapkan profil',
    'logout': 'Log keluar',
    'send_reset_link': 'Hantar pautan set semula',
    'back_to_login': 'Kembali ke log masuk',
    'submit': 'Hantar',
    'retry': 'Cuba lagi',
    'cancel': 'Batal',
    'confirm': 'Sahkan',
    'yes': 'Ya',
    'reload': 'Muat semula',
    'update_profile': 'Kemas kini profil',

    // Validation Messages
    'please_enter_email': 'Sila masukkan e-mel anda',
    'please_enter_valid_email': 'Sila masukkan e-mel yang sah',
    'please_enter_password': 'Sila masukkan kata laluan anda',
    'password_min_length': 'Kata laluan mestilah sekurang-kurangnya 6 aksara',
    'please_confirm_password': 'Sila sahkan kata laluan anda',
    'passwords_do_not_match': 'Kata laluan tidak sepadan',
    'please_enter_username': 'Sila masukkan nama pengguna anda',
    'username_min_length': 'Nama pengguna mestilah sekurang-kurangnya 3 aksara',
    'username_no_spaces': 'Nama pengguna tidak boleh mengandungi ruang',
    'please_select_country': 'Sila pilih negara anda',
    'please_select_birth_year': 'Sila pilih tahun lahir anda',
    'please_select_gender': 'Sila pilih jantina anda',
    'please_select_native_language': 'Sila pilih bahasa ibunda anda',

    // Social Login
    'or_sign_in_with': 'Atau log masuk dengan',
    'or_sign_up_with': 'Atau daftar dengan',

    // Navigation Links
    'dont_have_account': 'Tiada akaun? ',
    'already_have_account': 'Sudah mempunyai akaun? ',

    // Gender Options
    'male': 'Lelaki',
    'female': 'Perempuan',
    'prefer_not_to_say': 'Lebih suka tidak memberitahu',

    // Error Messages - Auth
    'error_updating_profile': 'Ralat mengemas kini profil: ',
    'error_loading_profile': 'Ralat memuatkan profil: ',
    'error_completing_profile': 'Ralat melengkapkan profil: ',
    'password_reset_email_sent': 'E-mel set semula kata laluan telah dihantar. Sila semak peti masuk anda.',
    'no_account_found': 'Tiada akaun dijumpai dengan alamat e-mel ini.',
    'invalid_email_address': 'Alamat e-mel tidak sah.',
    'too_many_attempts': 'Terlalu banyak percubaan. Sila cuba lagi kemudian.',
    'unknown_error': 'Ralat yang tidak diketahui berlaku',
    'unexpected_error': 'Ralat yang tidak dijangka berlaku',
    'unexpected_error_try_again': 'Ralat yang tidak dijangka berlaku. Sila cuba lagi.',
    'profile_updated_successfully': 'Profil berjaya dikemas kini',

    // Forgot Password
    'forgot_password': 'Lupa kata laluan?',
    'forgot_password_description': 'Masukkan alamat e-mel anda dan kami akan menghantar pautan untuk set semula kata laluan anda.',

    // Navigation
    'home': 'Utama',
    'decks': 'Dek',
    'flashcards': 'Kad kilat',
    'settings': 'Tetapan',
    'toggle_theme': 'Tukar tema',
    'settings_language': 'Bahasa',

    // Home Screen
    'good_morning': 'Selamat pagi',
    'good_afternoon': 'Selamat petang',
    'good_evening': 'Selamat malam',
    'lets_master_words': 'Mari kuasai beberapa perkataan hari ini',
    'stats_total': 'Jumlah',
    'stats_viewed': 'Dilihat',
    'stats_learning': 'Belajar',
    'stats_mastered': 'Dikuasai',
    'section_in_progress': 'DALAM KEMAJUAN',
    'section_not_started': 'BELUM DIMULAKAN',
    'section_mastered': 'DIKUASAI',

    // Resume Learning Card
    'resume_your_practice': 'Sambung Latihan Anda',
    'start_your_practice': 'Mulakan Latihan Anda',
    'last_studied': 'Terakhir dikaji @time',
    'complete': 'Selesai',
    'continue_learning': 'Teruskan belajar',
    'x_of_y_words_viewed': '@viewed daripada @total perkataan dilihat',
    'min_left': 'min lagi',
    'words_mastered_tooltip': 'Perkataan dikuasai',
    'mastered_x_words': 'Dikuasai @count perkataan',

    // App Drawer
    'edit_profile': 'Edit profil',
    'enable_dark_mode': 'Aktifkan mod gelap',
    'terms_and_conditions': 'Terma dan syarat',
    'privacy_policy': 'Dasar privasi',
    'contact_us': 'Hubungi kami',
    'share_app': 'Kongsi aplikasi',
    'delete_account': 'Padam akaun',
    'version': 'Versi 1.0.0',
    'logout_confirm_title': 'Log keluar',
    'logout_confirm_message': 'Adakah anda pasti mahu log keluar?',
    'delete_account_confirm_title': 'Sahkan',
    'delete_account_confirm_message': 'Adakah anda pasti mahu memadam akaun anda?',
    'share_app_text': 'Lihat aplikasi kad kilat GRE yang mengagumkan ini: https://www.google.com',

    // Flashcards Deck
    'failed_to_load_deck': 'Gagal memuatkan dek. Sila cuba lagi.',
    'reset_deck_confirm_title': 'Sahkan',
    'reset_deck_confirm_message': 'Adakah anda pasti mahu set semula dek ini?',
    'progress_overview': 'Ringkasan kemajuan',
    'todays_session': 'Sesi hari ini',
    'deck_breakdown': 'Pecahan dek',
    'word_categories': 'Kategori perkataan',
    'category_learning': 'Belajar',
    'category_reviewing': 'Mengkaji',
    'category_mastered': 'Dikuasai',
    'remaining': 'Berbaki',
    'words_label': '@label perkataan',

    // Flashcard Actions
    'hint': 'Petunjuk',
    'show_meaning': 'Tunjuk makna',
    'i_didnt_know': 'Saya tidak tahu',
    'i_knew': 'Saya tahu',
    'flashcard_hint': '💡 Petunjuk',
    'flashcard_show_meaning': 'Tunjuk makna',
    'flashcard_didnt_know': 'Saya tidak tahu',
    'flashcard_knew': 'Saya tahu',

    // Flashcard Status
    'status_new': 'Baharu',
    'status_learning': 'Belajar',
    'status_reviewing': 'Mengkaji',
    'status_mastered': 'Dikuasai',
    'deck_new': 'Baharu',
    'deck_learning': 'Belajar',
    'deck_reviewing': 'Mengkaji',
    'deck_mastered': 'Dikuasai',
    'deck_viewed': 'Dilihat',
    'deck_remaining': 'Berbaki',

    // SRA Indicators
    'sra_will_be_mastered': 'Perkataan ini akan dikuasai!',
    'sra_see_again_soon': 'Anda akan melihat ini lagi tidak lama lagi',
    'sra_next_review': 'Kajian seterusnya: ~@position kad',
    'sra_next_review_spacing': 'Kajian seterusnya: ~@position kad (menjarakkan!)',
    'word_will_be_mastered': 'Perkataan ini akan dikuasai!',
    'see_again_very_soon': 'Anda akan melihat ini lagi tidak lama lagi',
    'next_review': 'Kajian seterusnya:',
    'cards': 'kad',
    'spacing_out': 'menjarakkan!',
    'hint_example_sentence': 'Petunjuk - Ayat contoh:',
    'hint_try_recall': 'Cuba ingat makna dari konteks ini...',
    'try_recall_meaning': 'Cuba ingat makna dari konteks ini...',

    // Deck Complete
    'congratulations': 'Tahniah!!!',
    'deck_completed': 'selesai',
    'reset_deck': 'Set semula dek',
    'confirm_reset_deck': 'Adakah anda pasti mahu set semula dek ini?',

    // Flashcard Content Labels
    'meaning': 'Makna',
    'custom_meaning': 'Makna tersuai',
    'examples': 'Contoh',
    'words': 'Perkataan',

    // Loading
    'loading_ai_meanings': 'Tunggu sebentar! AI kami sedang mencipta makna yang diperibadikan untuk anda.',
    'loading_worth_wait': 'Ini mungkin mengambil beberapa saat, tetapi kami berjanji ia berbaloi untuk menunggu.',
    'ai_crafting_meanings': 'Tunggu sebentar! AI kami sedang mencipta makna yang diperibadikan untuk anda.',
    'wait_worth_it': 'Ini mungkin mengambil beberapa saat, tetapi kami berjanji ia berbaloi untuk menunggu.',

    // Countries
    'country_united_states': 'Amerika Syarikat',
    'country_united_kingdom': 'United Kingdom',
    'country_canada': 'Kanada',
    'country_australia': 'Australia',
    'country_india': 'India',
    'country_china': 'China',
    'country_japan': 'Jepun',
    'country_germany': 'Jerman',
    'country_france': 'Perancis',
    'country_spain': 'Sepanyol',
    'country_italy': 'Itali',
    'country_brazil': 'Brazil',
    'country_mexico': 'Mexico',
    'country_russia': 'Rusia',
    'country_south_korea': 'Korea Selatan',
    'country_thailand': 'Thailand',
    'country_malaysia': 'Malaysia',
    'country_vietnam': 'Vietnam',
    'country_bangladesh': 'Bangladesh',
    'country_philippines': 'Filipina',
    'country_other': 'Lain-lain',

    // Languages
    'lang_english': 'Inggeris',
    'lang_spanish': 'Sepanyol',
    'lang_french': 'Perancis',
    'lang_german': 'Jerman',
    'lang_chinese': 'Cina',
    'lang_japanese': 'Jepun',
    'lang_korean': 'Korea',
    'lang_hindi': 'Hindi',
    'lang_arabic': 'Arab',
    'lang_russian': 'Rusia',
    'lang_portuguese': 'Portugis',
    'lang_italian': 'Itali',
    'lang_dutch': 'Belanda',
    'lang_turkish': 'Turki',
    'lang_thai': 'Thai',
    'lang_malay': 'Melayu',
    'lang_vietnamese': 'Vietnam',
    'lang_bengali': 'Bengali',
    'lang_filipino': 'Filipino',
    'lang_other': 'Lain-lain',
  };

  // ==================== VIETNAMESE (VI) ====================
  static final Map<String, String> _viVN = {
    // App Info
    'app_name': 'GRE Flashcards',
    'app_title': 'GRE Vocabulary\nFlashcards',
    'splash_message': 'Xây dựng vốn từ vựng GRE của bạn!',

    // Auth Screens
    'login_title': 'Đăng nhập vào Tài khoản của bạn',
    'signup_title': 'Tạo Tài khoản của bạn',
    'profile_completion_title': 'Hoàn thành Hồ sơ của bạn',
    'tell_us_about_yourself': 'Hãy cho chúng tôi biết về bạn',

    // Form Labels
    'email': 'Email',
    'password': 'Mật khẩu',
    'confirm_password': 'Xác nhận mật khẩu',
    'username': 'Tên',
    'country': 'Quốc gia',
    'birth_year': 'Năm sinh',
    'gender': 'Giới tính',
    'native_language': 'Ngôn ngữ bản địa',

    // Form Hints
    'enter_email': 'Nhập email của bạn',
    'enter_password': 'Nhập mật khẩu của bạn',
    'confirm_your_password': 'Xác nhận mật khẩu của bạn',
    'enter_username': 'Nhập tên của bạn',
    'select_country': 'Chọn quốc gia của bạn',
    'select_birth_year': 'Chọn năm sinh của bạn',
    'select_gender': 'Chọn giới tính của bạn',
    'select_native_language': 'Chọn ngôn ngữ bản địa của bạn',

    // Buttons
    'sign_in': 'Đăng nhập',
    'sign_up': 'Đăng ký',
    'complete_profile': 'Hoàn thành hồ sơ',
    'logout': 'Đăng xuất',
    'send_reset_link': 'Gửi liên kết đặt lại',
    'back_to_login': 'Quay lại đăng nhập',
    'submit': 'Gửi',
    'retry': 'Thử lại',
    'cancel': 'Hủy',
    'confirm': 'Xác nhận',
    'yes': 'Có',
    'reload': 'Tải lại',
    'update_profile': 'Cập nhật hồ sơ',

    // Validation Messages
    'please_enter_email': 'Vui lòng nhập email của bạn',
    'please_enter_valid_email': 'Vui lòng nhập email hợp lệ',
    'please_enter_password': 'Vui lòng nhập mật khẩu của bạn',
    'password_min_length': 'Mật khẩu phải có ít nhất 6 ký tự',
    'please_confirm_password': 'Vui lòng xác nhận mật khẩu của bạn',
    'passwords_do_not_match': 'Mật khẩu không khớp',
    'please_enter_username': 'Vui lòng nhập tên người dùng của bạn',
    'username_min_length': 'Tên người dùng phải có ít nhất 3 ký tự',
    'username_no_spaces': 'Tên người dùng không được chứa khoảng trắng',
    'please_select_country': 'Vui lòng chọn quốc gia của bạn',
    'please_select_birth_year': 'Vui lòng chọn năm sinh của bạn',
    'please_select_gender': 'Vui lòng chọn giới tính của bạn',
    'please_select_native_language': 'Vui lòng chọn ngôn ngữ bản địa của bạn',

    // Social Login
    'or_sign_in_with': 'Hoặc đăng nhập với',
    'or_sign_up_with': 'Hoặc đăng ký với',

    // Navigation Links
    'dont_have_account': 'Chưa có tài khoản? ',
    'already_have_account': 'Đã có tài khoản? ',

    // Gender Options
    'male': 'Nam',
    'female': 'Nữ',
    'prefer_not_to_say': 'Không muốn nói',

    // Error Messages - Auth
    'error_updating_profile': 'Lỗi cập nhật hồ sơ: ',
    'error_loading_profile': 'Lỗi tải hồ sơ: ',
    'error_completing_profile': 'Lỗi hoàn thành hồ sơ: ',
    'password_reset_email_sent': 'Email đặt lại mật khẩu đã được gửi. Vui lòng kiểm tra hộp thư của bạn.',
    'no_account_found': 'Không tìm thấy tài khoản với địa chỉ email này.',
    'invalid_email_address': 'Địa chỉ email không hợp lệ.',
    'too_many_attempts': 'Quá nhiều lần thử. Vui lòng thử lại sau.',
    'unknown_error': 'Đã xảy ra lỗi không xác định',
    'unexpected_error': 'Đã xảy ra lỗi không mong đợi',
    'unexpected_error_try_again': 'Đã xảy ra lỗi không mong đợi. Vui lòng thử lại.',
    'profile_updated_successfully': 'Cập nhật hồ sơ thành công',

    // Forgot Password
    'forgot_password': 'Quên mật khẩu?',
    'forgot_password_description': 'Nhập địa chỉ email của bạn và chúng tôi sẽ gửi cho bạn liên kết để đặt lại mật khẩu.',

    // Navigation
    'home': 'Trang chủ',
    'decks': 'Bộ thẻ',
    'flashcards': 'Thẻ ghi nhớ',
    'settings': 'Cài đặt',
    'toggle_theme': 'Chuyển đổi chủ đề',
    'settings_language': 'Ngôn ngữ',

    // Home Screen
    'good_morning': 'Chào buổi sáng',
    'good_afternoon': 'Chào buổi chiều',
    'good_evening': 'Chào buổi tối',
    'lets_master_words': 'Hãy làm chủ một số từ hôm nay',
    'stats_total': 'Tổng cộng',
    'stats_viewed': 'Đã xem',
    'stats_learning': 'Đang học',
    'stats_mastered': 'Đã thành thạo',
    'section_in_progress': 'ĐANG TIẾN HÀNH',
    'section_not_started': 'CHƯA BẮT ĐẦU',
    'section_mastered': 'ĐÃ THÀNH THẠO',

    // Resume Learning Card
    'resume_your_practice': 'Tiếp tục Luyện tập',
    'start_your_practice': 'Bắt đầu Luyện tập',
    'last_studied': 'Học lần cuối @time',
    'complete': 'Hoàn thành',
    'continue_learning': 'Tiếp tục học',
    'x_of_y_words_viewed': '@viewed trong số @total từ đã xem',
    'min_left': 'phút còn lại',
    'words_mastered_tooltip': 'Từ đã thành thạo',
    'mastered_x_words': 'Đã thành thạo @count từ',

    // App Drawer
    'edit_profile': 'Chỉnh sửa hồ sơ',
    'enable_dark_mode': 'Bật chế độ tối',
    'terms_and_conditions': 'Điều khoản và điều kiện',
    'privacy_policy': 'Chính sách bảo mật',
    'contact_us': 'Liên hệ chúng tôi',
    'share_app': 'Chia sẻ ứng dụng',
    'delete_account': 'Xóa tài khoản',
    'version': 'Phiên bản 1.0.0',
    'logout_confirm_title': 'Đăng xuất',
    'logout_confirm_message': 'Bạn có chắc chắn muốn đăng xuất?',
    'delete_account_confirm_title': 'Xác nhận',
    'delete_account_confirm_message': 'Bạn có chắc chắn muốn xóa tài khoản của mình?',
    'share_app_text': 'Hãy xem ứng dụng flashcard GRE tuyệt vời này: https://www.google.com',

    // Flashcards Deck
    'failed_to_load_deck': 'Không tải được bộ thẻ. Vui lòng thử lại.',
    'reset_deck_confirm_title': 'Xác nhận',
    'reset_deck_confirm_message': 'Bạn có chắc chắn muốn đặt lại bộ thẻ này?',
    'progress_overview': 'Tổng quan tiến độ',
    'todays_session': 'Phiên hôm nay',
    'deck_breakdown': 'Phân tích bộ thẻ',
    'word_categories': 'Danh mục từ',
    'category_learning': 'Đang học',
    'category_reviewing': 'Đang ôn tập',
    'category_mastered': 'Đã thành thạo',
    'remaining': 'Còn lại',
    'words_label': '@label từ',

    // Flashcard Actions
    'hint': 'Gợi ý',
    'show_meaning': 'Hiện nghĩa',
    'i_didnt_know': 'Tôi không biết',
    'i_knew': 'Tôi đã biết',
    'flashcard_hint': '💡 Gợi ý',
    'flashcard_show_meaning': 'Hiện nghĩa',
    'flashcard_didnt_know': 'Tôi không biết',
    'flashcard_knew': 'Tôi đã biết',

    // Flashcard Status
    'status_new': 'Mới',
    'status_learning': 'Đang học',
    'status_reviewing': 'Đang ôn tập',
    'status_mastered': 'Đã thành thạo',
    'deck_new': 'Mới',
    'deck_learning': 'Đang học',
    'deck_reviewing': 'Đang ôn tập',
    'deck_mastered': 'Đã thành thạo',
    'deck_viewed': 'Đã xem',
    'deck_remaining': 'Còn lại',

    // SRA Indicators
    'sra_will_be_mastered': 'Từ này sẽ được thành thạo!',
    'sra_see_again_soon': 'Bạn sẽ thấy lại từ này sớm thôi',
    'sra_next_review': 'Ôn tập tiếp theo: ~@position thẻ',
    'sra_next_review_spacing': 'Ôn tập tiếp theo: ~@position thẻ (đang giãn cách!)',
    'word_will_be_mastered': 'Từ này sẽ được thành thạo!',
    'see_again_very_soon': 'Bạn sẽ thấy lại từ này sớm thôi',
    'next_review': 'Ôn tập tiếp theo:',
    'cards': 'thẻ',
    'spacing_out': 'đang giãn cách!',
    'hint_example_sentence': 'Gợi ý - Câu ví dụ:',
    'hint_try_recall': 'Hãy thử nhớ lại nghĩa từ ngữ cảnh này...',
    'try_recall_meaning': 'Hãy thử nhớ lại nghĩa từ ngữ cảnh này...',

    // Deck Complete
    'congratulations': 'Chúc mừng!!!',
    'deck_completed': 'đã hoàn thành',
    'reset_deck': 'Đặt lại bộ thẻ',
    'confirm_reset_deck': 'Bạn có chắc chắn muốn đặt lại bộ thẻ này?',

    // Flashcard Content Labels
    'meaning': 'Nghĩa',
    'custom_meaning': 'Nghĩa tùy chỉnh',
    'examples': 'Ví dụ',
    'words': 'Từ',

    // Loading
    'loading_ai_meanings': 'Hãy chờ một chút! AI của chúng tôi đang tạo nghĩa được cá nhân hóa cho bạn.',
    'loading_worth_wait': 'Điều này có thể mất vài giây, nhưng chúng tôi hứa nó xứng đáng để chờ đợi.',
    'ai_crafting_meanings': 'Hãy chờ một chút! AI của chúng tôi đang tạo nghĩa được cá nhân hóa cho bạn.',
    'wait_worth_it': 'Điều này có thể mất vài giây, nhưng chúng tôi hứa nó xứng đáng để chờ đợi.',

    // Countries
    'country_united_states': 'Hoa Kỳ',
    'country_united_kingdom': 'Vương quốc Anh',
    'country_canada': 'Canada',
    'country_australia': 'Úc',
    'country_india': 'Ấn Độ',
    'country_china': 'Trung Quốc',
    'country_japan': 'Nhật Bản',
    'country_germany': 'Đức',
    'country_france': 'Pháp',
    'country_spain': 'Tây Ban Nha',
    'country_italy': 'Ý',
    'country_brazil': 'Brazil',
    'country_mexico': 'Mexico',
    'country_russia': 'Nga',
    'country_south_korea': 'Hàn Quốc',
    'country_thailand': 'Thái Lan',
    'country_malaysia': 'Malaysia',
    'country_vietnam': 'Việt Nam',
    'country_bangladesh': 'Bangladesh',
    'country_philippines': 'Philippines',
    'country_other': 'Khác',

    // Languages
    'lang_english': 'Tiếng Anh',
    'lang_spanish': 'Tiếng Tây Ban Nha',
    'lang_french': 'Tiếng Pháp',
    'lang_german': 'Tiếng Đức',
    'lang_chinese': 'Tiếng Trung',
    'lang_japanese': 'Tiếng Nhật',
    'lang_korean': 'Tiếng Hàn',
    'lang_hindi': 'Tiếng Hindi',
    'lang_arabic': 'Tiếng Ả Rập',
    'lang_russian': 'Tiếng Nga',
    'lang_portuguese': 'Tiếng Bồ Đào Nha',
    'lang_italian': 'Tiếng Ý',
    'lang_dutch': 'Tiếng Hà Lan',
    'lang_turkish': 'Tiếng Thổ Nhĩ Kỳ',
    'lang_thai': 'Tiếng Thái',
    'lang_malay': 'Tiếng Mã Lai',
    'lang_vietnamese': 'Tiếng Việt',
    'lang_bengali': 'Tiếng Bengal',
    'lang_filipino': 'Tiếng Filipino',
    'lang_other': 'Khác',
  };

  // ==================== BENGALI (BN) ====================
  static final Map<String, String> _bnBD = {
    // App Info
    'app_name': 'GRE Flashcards',
    'app_title': 'GRE Vocabulary\nFlashcards',
    'splash_message': 'আপনার GRE শব্দভাণ্ডার তৈরি করুন!',

    // Auth Screens
    'login_title': 'আপনার অ্যাকাউন্টে লগইন করুন',
    'signup_title': 'আপনার অ্যাকাউন্ট তৈরি করুন',
    'profile_completion_title': 'আপনার প্রোফাইল সম্পূর্ণ করুন',
    'tell_us_about_yourself': 'আপনার সম্পর্কে আমাদের বলুন',

    // Form Labels
    'email': 'ইমেইল',
    'password': 'পাসওয়ার্ড',
    'confirm_password': 'পাসওয়ার্ড নিশ্চিত করুন',
    'username': 'নাম',
    'country': 'দেশ',
    'birth_year': 'জন্ম বছর',
    'gender': 'লিঙ্গ',
    'native_language': 'মাতৃভাষা',

    // Form Hints
    'enter_email': 'আপনার ইমেইল লিখুন',
    'enter_password': 'আপনার পাসওয়ার্ড লিখুন',
    'confirm_your_password': 'আপনার পাসওয়ার্ড নিশ্চিত করুন',
    'enter_username': 'আপনার নাম লিখুন',
    'select_country': 'আপনার দেশ নির্বাচন করুন',
    'select_birth_year': 'আপনার জন্ম বছর নির্বাচন করুন',
    'select_gender': 'আপনার লিঙ্গ নির্বাচন করুন',
    'select_native_language': 'আপনার মাতৃভাষা নির্বাচন করুন',

    // Buttons
    'sign_in': 'সাইন ইন',
    'sign_up': 'সাইন আপ',
    'complete_profile': 'প্রোফাইল সম্পূর্ণ করুন',
    'logout': 'লগ আউট',
    'send_reset_link': 'রিসেট লিঙ্ক পাঠান',
    'back_to_login': 'লগইনে ফিরে যান',
    'submit': 'জমা দিন',
    'retry': 'পুনরায় চেষ্টা করুন',
    'cancel': 'বাতিল',
    'confirm': 'নিশ্চিত করুন',
    'yes': 'হ্যাঁ',
    'reload': 'পুনরায় লোড করুন',
    'update_profile': 'প্রোফাইল আপডেট করুন',

    // Validation Messages
    'please_enter_email': 'অনুগ্রহ করে আপনার ইমেইল লিখুন',
    'please_enter_valid_email': 'অনুগ্রহ করে একটি বৈধ ইমেইল লিখুন',
    'please_enter_password': 'অনুগ্রহ করে আপনার পাসওয়ার্ড লিখুন',
    'password_min_length': 'পাসওয়ার্ড কমপক্ষে ৬ অক্ষরের হতে হবে',
    'please_confirm_password': 'অনুগ্রহ করে আপনার পাসওয়ার্ড নিশ্চিত করুন',
    'passwords_do_not_match': 'পাসওয়ার্ড মিলছে না',
    'please_enter_username': 'অনুগ্রহ করে আপনার ব্যবহারকারীর নাম লিখুন',
    'username_min_length': 'ব্যবহারকারীর নাম কমপক্ষে ৩ অক্ষরের হতে হবে',
    'username_no_spaces': 'ব্যবহারকারীর নাম কোন স্পেস ধারণ করতে পারে না',
    'please_select_country': 'অনুগ্রহ করে আপনার দেশ নির্বাচন করুন',
    'please_select_birth_year': 'অনুগ্রহ করে আপনার জন্ম বছর নির্বাচন করুন',
    'please_select_gender': 'অনুগ্রহ করে আপনার লিঙ্গ নির্বাচন করুন',
    'please_select_native_language': 'অনুগ্রহ করে আপনার মাতৃভাষা নির্বাচন করুন',

    // Social Login
    'or_sign_in_with': 'অথবা সাইন ইন করুন',
    'or_sign_up_with': 'অথবা সাইন আপ করুন',

    // Navigation Links
    'dont_have_account': 'অ্যাকাউন্ট নেই? ',
    'already_have_account': 'ইতিমধ্যে একটি অ্যাকাউন্ট আছে? ',

    // Gender Options
    'male': 'পুরুষ',
    'female': 'মহিলা',
    'prefer_not_to_say': 'বলতে চাই না',

    // Error Messages - Auth
    'error_updating_profile': 'প্রোফাইল আপডেট করতে ত্রুটি: ',
    'error_loading_profile': 'প্রোফাইল লোড করতে ত্রুটি: ',
    'error_completing_profile': 'প্রোফাইল সম্পূর্ণ করতে ত্রুটি: ',
    'password_reset_email_sent': 'পাসওয়ার্ড রিসেট ইমেইল পাঠানো হয়েছে। অনুগ্রহ করে আপনার ইনবক্স চেক করুন।',
    'no_account_found': 'এই ইমেইল ঠিকানা দিয়ে কোন অ্যাকাউন্ট পাওয়া যায়নি।',
    'invalid_email_address': 'ইমেইল ঠিকানা বৈধ নয়।',
    'too_many_attempts': 'অনেক বেশি প্রচেষ্টা। অনুগ্রহ করে পরে আবার চেষ্টা করুন।',
    'unknown_error': 'একটি অজানা ত্রুটি ঘটেছে',
    'unexpected_error': 'একটি অপ্রত্যাশিত ত্রুটি ঘটেছে',
    'unexpected_error_try_again': 'একটি অপ্রত্যাশিত ত্রুটি ঘটেছে। অনুগ্রহ করে আবার চেষ্টা করুন।',
    'profile_updated_successfully': 'প্রোফাইল সফলভাবে আপডেট হয়েছে',

    // Forgot Password
    'forgot_password': 'পাসওয়ার্ড ভুলে গেছেন?',
    'forgot_password_description': 'আপনার ইমেইল ঠিকানা লিখুন এবং আমরা আপনাকে আপনার পাসওয়ার্ড রিসেট করার জন্য একটি লিঙ্ক পাঠাবো।',

    // Navigation
    'home': 'হোম',
    'decks': 'ডেক',
    'flashcards': 'ফ্ল্যাশকার্ড',
    'settings': 'সেটিংস',
    'toggle_theme': 'থিম পরিবর্তন করুন',
    'settings_language': 'ভাষা',

    // Home Screen
    'good_morning': 'সুপ্রভাত',
    'good_afternoon': 'শুভ অপরাহ্ন',
    'good_evening': 'শুভ সন্ধ্যা',
    'lets_master_words': 'আজ কিছু শব্দ আয়ত্ত করি',
    'stats_total': 'মোট',
    'stats_viewed': 'দেখা হয়েছে',
    'stats_learning': 'শেখা হচ্ছে',
    'stats_mastered': 'আয়ত্ত করা হয়েছে',
    'section_in_progress': 'প্রগতিতে',
    'section_not_started': 'শুরু হয়নি',
    'section_mastered': 'আয়ত্ত হয়েছে',

    // Resume Learning Card
    'resume_your_practice': 'আপনার অনুশীলন পুনরায় শুরু করুন',
    'start_your_practice': 'আপনার অনুশীলন শুরু করুন',
    'last_studied': 'সর্বশেষ পড়া হয়েছিল @time',
    'complete': 'সম্পূর্ণ',
    'continue_learning': 'শেখা চালিয়ে যান',
    'x_of_y_words_viewed': '@total এর মধ্যে @viewed শব্দ দেখা হয়েছে',
    'min_left': 'মিনিট বাকি',
    'words_mastered_tooltip': 'আয়ত্ত করা শব্দ',
    'mastered_x_words': '@count শব্দ আয়ত্ত করা হয়েছে',

    // App Drawer
    'edit_profile': 'প্রোফাইল সম্পাদনা করুন',
    'enable_dark_mode': 'ডার্ক মোড সক্রিয় করুন',
    'terms_and_conditions': 'শর্তাবলী',
    'privacy_policy': 'গোপনীয়তা নীতি',
    'contact_us': 'আমাদের সাথে যোগাযোগ করুন',
    'share_app': 'অ্যাপ শেয়ার করুন',
    'delete_account': 'অ্যাকাউন্ট মুছুন',
    'version': 'সংস্করণ 1.0.0',
    'logout_confirm_title': 'লগ আউট',
    'logout_confirm_message': 'আপনি কি নিশ্চিত যে আপনি লগ আউট করতে চান?',
    'delete_account_confirm_title': 'নিশ্চিত করুন',
    'delete_account_confirm_message': 'আপনি কি নিশ্চিত যে আপনি আপনার অ্যাকাউন্ট মুছতে চান?',
    'share_app_text': 'এই দুর্দান্ত GRE ফ্ল্যাশকার্ড অ্যাপটি দেখুন: https://www.google.com',

    // Flashcards Deck
    'failed_to_load_deck': 'ডেক লোড করতে ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।',
    'reset_deck_confirm_title': 'নিশ্চিত করুন',
    'reset_deck_confirm_message': 'আপনি কি নিশ্চিত যে আপনি এই ডেক রিসেট করতে চান?',
    'progress_overview': 'অগ্রগতি সংক্ষিপ্ত বিবরণ',
    'todays_session': 'আজকের সেশন',
    'deck_breakdown': 'ডেক বিভাজন',
    'word_categories': 'শব্দ বিভাগ',
    'category_learning': 'শেখা হচ্ছে',
    'category_reviewing': 'পর্যালোচনা করা হচ্ছে',
    'category_mastered': 'আয়ত্ত করা হয়েছে',
    'remaining': 'অবশিষ্ট',
    'words_label': '@label শব্দ',

    // Flashcard Actions
    'hint': 'ইঙ্গিত',
    'show_meaning': 'অর্থ দেখান',
    'i_didnt_know': 'আমি জানতাম না',
    'i_knew': 'আমি জানতাম',
    'flashcard_hint': '💡 ইঙ্গিত',
    'flashcard_show_meaning': 'অর্থ দেখান',
    'flashcard_didnt_know': 'আমি জানতাম না',
    'flashcard_knew': 'আমি জানতাম',

    // Flashcard Status
    'status_new': 'নতুন',
    'status_learning': 'শেখা হচ্ছে',
    'status_reviewing': 'পর্যালোচনা করা হচ্ছে',
    'status_mastered': 'আয়ত্ত করা হয়েছে',
    'deck_new': 'নতুন',
    'deck_learning': 'শেখা হচ্ছে',
    'deck_reviewing': 'পর্যালোচনা করা হচ্ছে',
    'deck_mastered': 'আয়ত্ত করা হয়েছে',
    'deck_viewed': 'দেখা হয়েছে',
    'deck_remaining': 'অবশিষ্ট',

    // SRA Indicators
    'sra_will_be_mastered': 'এই শব্দটি আয়ত্ত হবে!',
    'sra_see_again_soon': 'আপনি এটি শীঘ্রই আবার দেখতে পাবেন',
    'sra_next_review': 'পরবর্তী পর্যালোচনা: ~@position কার্ড',
    'sra_next_review_spacing': 'পরবর্তী পর্যালোচনা: ~@position কার্ড (ফাঁক বাড়ছে!)',
    'word_will_be_mastered': 'এই শব্দটি আয়ত্ত হবে!',
    'see_again_very_soon': 'আপনি এটি শীঘ্রই আবার দেখতে পাবেন',
    'next_review': 'পরবর্তী পর্যালোচনা:',
    'cards': 'কার্ড',
    'spacing_out': 'ফাঁক বাড়ছে!',
    'hint_example_sentence': 'ইঙ্গিত - উদাহরণ বাক্য:',
    'hint_try_recall': 'এই প্রসঙ্গ থেকে অর্থ মনে করার চেষ্টা করুন...',
    'try_recall_meaning': 'এই প্রসঙ্গ থেকে অর্থ মনে করার চেষ্টা করুন...',

    // Deck Complete
    'congratulations': 'অভিনন্দন!!!',
    'deck_completed': 'সম্পূর্ণ হয়েছে',
    'reset_deck': 'ডেক রিসেট করুন',
    'confirm_reset_deck': 'আপনি কি নিশ্চিত যে আপনি এই ডেক রিসেট করতে চান?',

    // Flashcard Content Labels
    'meaning': 'অর্থ',
    'custom_meaning': 'কাস্টম অর্থ',
    'examples': 'উদাহরণ',
    'words': 'শব্দ',

    // Loading
    'loading_ai_meanings': 'অপেক্ষা করুন! আমাদের AI আপনার জন্য ব্যক্তিগতকৃত অর্থ তৈরি করছে।',
    'loading_worth_wait': 'এটি কয়েক সেকেন্ড সময় নিতে পারে, কিন্তু আমরা প্রতিশ্রুতি দিচ্ছি এটি অপেক্ষার যোগ্য।',
    'ai_crafting_meanings': 'অপেক্ষা করুন! আমাদের AI আপনার জন্য ব্যক্তিগতকৃত অর্থ তৈরি করছে।',
    'wait_worth_it': 'এটি কয়েক সেকেন্ড সময় নিতে পারে, কিন্তু আমরা প্রতিশ্রুতি দিচ্ছি এটি অপেক্ষার যোগ্য।',

    // Countries
    'country_united_states': 'মার্কিন যুক্তরাষ্ট্র',
    'country_united_kingdom': 'যুক্তরাজ্য',
    'country_canada': 'কানাডা',
    'country_australia': 'অস্ট্রেলিয়া',
    'country_india': 'ভারত',
    'country_china': 'চীন',
    'country_japan': 'জাপান',
    'country_germany': 'জার্মানি',
    'country_france': 'ফ্রান্স',
    'country_spain': 'স্পেন',
    'country_italy': 'ইতালি',
    'country_brazil': 'ব্রাজিল',
    'country_mexico': 'মেক্সিকো',
    'country_russia': 'রাশিয়া',
    'country_south_korea': 'দক্ষিণ কোরিয়া',
    'country_thailand': 'থাইল্যান্ড',
    'country_malaysia': 'মালয়েশিয়া',
    'country_vietnam': 'ভিয়েতনাম',
    'country_bangladesh': 'বাংলাদেশ',
    'country_philippines': 'ফিলিপাইন',
    'country_other': 'অন্যান্য',

    // Languages
    'lang_english': 'ইংরেজি',
    'lang_spanish': 'স্প্যানিশ',
    'lang_french': 'ফরাসি',
    'lang_german': 'জার্মান',
    'lang_chinese': 'চীনা',
    'lang_japanese': 'জাপানি',
    'lang_korean': 'কোরিয়ান',
    'lang_hindi': 'হিন্দি',
    'lang_arabic': 'আরবি',
    'lang_russian': 'রাশিয়ান',
    'lang_portuguese': 'পর্তুগিজ',
    'lang_italian': 'ইতালীয়',
    'lang_dutch': 'ডাচ',
    'lang_turkish': 'তুর্কি',
    'lang_thai': 'থাই',
    'lang_malay': 'মালয়',
    'lang_vietnamese': 'ভিয়েতনামি',
    'lang_bengali': 'বাংলা',
    'lang_filipino': 'ফিলিপিনো',
    'lang_other': 'অন্যান্য',
  };

  // ==================== FILIPINO (TL) ====================
  static final Map<String, String> _tlPH = {
    // App Info
    'app_name': 'GRE Flashcards',
    'app_title': 'GRE Vocabulary\nFlashcards',
    'splash_message': 'Bumuo ng iyong GRE vocab!',

    // Auth Screens
    'login_title': 'Mag-login sa iyong Account',
    'signup_title': 'Lumikha ng iyong Account',
    'profile_completion_title': 'Kumpletuhin ang iyong Profile',
    'tell_us_about_yourself': 'Sabihin sa amin ang tungkol sa iyo',

    // Form Labels
    'email': 'Email',
    'password': 'Password',
    'confirm_password': 'Kumpirmahin ang Password',
    'username': 'Pangalan',
    'country': 'Bansa',
    'birth_year': 'Taon ng Kapanganakan',
    'gender': 'Kasarian',
    'native_language': 'Katutubong Wika',

    // Form Hints
    'enter_email': 'Ilagay ang iyong email',
    'enter_password': 'Ilagay ang iyong password',
    'confirm_your_password': 'Kumpirmahin ang iyong password',
    'enter_username': 'Ilagay ang iyong pangalan',
    'select_country': 'Piliin ang iyong bansa',
    'select_birth_year': 'Piliin ang iyong taon ng kapanganakan',
    'select_gender': 'Piliin ang iyong kasarian',
    'select_native_language': 'Piliin ang iyong katutubong wika',

    // Buttons
    'sign_in': 'Mag-sign in',
    'sign_up': 'Mag-sign up',
    'complete_profile': 'Kumpletuhin ang Profile',
    'logout': 'Mag-logout',
    'send_reset_link': 'Ipadala ang Reset Link',
    'back_to_login': 'Bumalik sa Login',
    'submit': 'Isumite',
    'retry': 'Subukan muli',
    'cancel': 'Kanselahin',
    'confirm': 'Kumpirmahin',
    'yes': 'Oo',
    'reload': 'I-reload',
    'update_profile': 'I-update ang Profile',

    // Validation Messages
    'please_enter_email': 'Mangyaring ilagay ang iyong email',
    'please_enter_valid_email': 'Mangyaring maglagay ng valid na email',
    'please_enter_password': 'Mangyaring ilagay ang iyong password',
    'password_min_length': 'Ang password ay dapat ay hindi bababa sa 6 na character',
    'please_confirm_password': 'Mangyaring kumpirmahin ang iyong password',
    'passwords_do_not_match': 'Ang mga password ay hindi nagtutugma',
    'please_enter_username': 'Mangyaring ilagay ang iyong username',
    'username_min_length': 'Ang username ay dapat ay hindi bababa sa 3 na character',
    'username_no_spaces': 'Ang username ay hindi maaaring maglaman ng mga puwang',
    'please_select_country': 'Mangyaring piliin ang iyong bansa',
    'please_select_birth_year': 'Mangyaring piliin ang iyong taon ng kapanganakan',
    'please_select_gender': 'Mangyaring piliin ang iyong kasarian',
    'please_select_native_language': 'Mangyaring piliin ang iyong katutubong wika',

    // Social Login
    'or_sign_in_with': 'O mag-sign in gamit ang',
    'or_sign_up_with': 'O mag-sign up gamit ang',

    // Navigation Links
    'dont_have_account': 'Wala pang account? ',
    'already_have_account': 'Mayroon na bang account? ',

    // Gender Options
    'male': 'Lalaki',
    'female': 'Babae',
    'prefer_not_to_say': 'Ayaw sabihin',

    // Error Messages - Auth
    'error_updating_profile': 'Error sa pag-update ng profile: ',
    'error_loading_profile': 'Error sa pag-load ng profile: ',
    'error_completing_profile': 'Error sa pagkumpleto ng profile: ',
    'password_reset_email_sent': 'Na-send na ang password reset email. Pakisuri ang iyong inbox.',
    'no_account_found': 'Walang account na nahanap na may email address na ito.',
    'invalid_email_address': 'Ang email address ay hindi valid.',
    'too_many_attempts': 'Masyadong maraming pagtatangka. Mangyaring subukan muli mamaya.',
    'unknown_error': 'Isang hindi kilalang error ang nangyari',
    'unexpected_error': 'Isang hindi inaasahang error ang nangyari',
    'unexpected_error_try_again': 'Isang hindi inaasahang error ang nangyari. Mangyaring subukan muli.',
    'profile_updated_successfully': 'Matagumpay na na-update ang profile',

    // Forgot Password
    'forgot_password': 'Nakalimutan ang Password?',
    'forgot_password_description': 'Ilagay ang iyong email address at ipapadala namin sa iyo ang link para i-reset ang iyong password.',

    // Navigation
    'home': 'Home',
    'decks': 'Mga Deck',
    'flashcards': 'Mga Flashcard',
    'settings': 'Mga Setting',
    'toggle_theme': 'Baguhin ang Theme',
    'settings_language': 'Wika',

    // Home Screen
    'good_morning': 'Magandang umaga',
    'good_afternoon': 'Magandang hapon',
    'good_evening': 'Magandang gabi',
    'lets_master_words': 'Mag-master tayo ng ilang salita ngayon',
    'stats_total': 'Kabuuan',
    'stats_viewed': 'Napanood',
    'stats_learning': 'Nag-aaral',
    'stats_mastered': 'Na-master',
    'section_in_progress': 'GINAGAWA',
    'section_not_started': 'HINDI PA NAGSISIMULA',
    'section_mastered': 'NA-MASTER',

    // Resume Learning Card
    'resume_your_practice': 'Ipagpatuloy ang iyong Pagsasanay',
    'start_your_practice': 'Simulan ang iyong Pagsasanay',
    'last_studied': 'Huling nag-aral @time',
    'complete': 'Kumpleto',
    'continue_learning': 'Magpatuloy sa pag-aaral',
    'x_of_y_words_viewed': '@viewed sa @total salita ang napanood',
    'min_left': 'min natitira',
    'words_mastered_tooltip': 'Mga salitang na-master',
    'mastered_x_words': 'Na-master ang @count salita',

    // App Drawer
    'edit_profile': 'I-edit ang Profile',
    'enable_dark_mode': 'Paganahin ang dark mode',
    'terms_and_conditions': 'Mga Tuntunin at Kondisyon',
    'privacy_policy': 'Patakaran sa Privacy',
    'contact_us': 'Makipag-ugnayan sa Amin',
    'share_app': 'I-share ang App',
    'delete_account': 'Tanggalin ang Account',
    'version': 'Bersyon 1.0.0',
    'logout_confirm_title': 'Mag-logout',
    'logout_confirm_message': 'Sigurado ka bang gusto mong mag-logout?',
    'delete_account_confirm_title': 'Kumpirmahin',
    'delete_account_confirm_message': 'Sigurado ka bang gusto mong tanggalin ang iyong account?',
    'share_app_text': 'Tingnan ang kamangha-manghang GRE flashcard app na ito: https://www.google.com',

    // Flashcards Deck
    'failed_to_load_deck': 'Hindi na-load ang deck. Mangyaring subukan muli.',
    'reset_deck_confirm_title': 'Kumpirmahin',
    'reset_deck_confirm_message': 'Sigurado ka bang gusto mong i-reset ang deck na ito?',
    'progress_overview': 'Pangkalahatang-ideya ng Pag-unlad',
    'todays_session': 'Session Ngayong Araw',
    'deck_breakdown': 'Breakdown ng Deck',
    'word_categories': 'Mga Kategorya ng Salita',
    'category_learning': 'Nag-aaral',
    'category_reviewing': 'Sinusuri',
    'category_mastered': 'Na-master',
    'remaining': 'Natitira',
    'words_label': '@label Mga Salita',

    // Flashcard Actions
    'hint': 'Pahiwatig',
    'show_meaning': 'Ipakita ang Kahulugan',
    'i_didnt_know': 'Hindi Ko Alam',
    'i_knew': 'Alam Ko',
    'flashcard_hint': '💡 Pahiwatig',
    'flashcard_show_meaning': 'Ipakita ang Kahulugan',
    'flashcard_didnt_know': 'Hindi Ko Alam',
    'flashcard_knew': 'Alam Ko',

    // Flashcard Status
    'status_new': 'Bago',
    'status_learning': 'Nag-aaral',
    'status_reviewing': 'Sinusuri',
    'status_mastered': 'Na-master',
    'deck_new': 'Bago',
    'deck_learning': 'Nag-aaral',
    'deck_reviewing': 'Sinusuri',
    'deck_mastered': 'Na-master',
    'deck_viewed': 'Nakita',
    'deck_remaining': 'Natitira',

    // SRA Indicators
    'sra_will_be_mastered': 'Maa-master ang salitang ito!',
    'sra_see_again_soon': 'Makikita mo ito muli sa lalong madaling panahon',
    'sra_next_review': 'Susunod na pagsusuri: ~@position mga card',
    'sra_next_review_spacing': 'Susunod na pagsusuri: ~@position mga card (umiiwas!)',
    'word_will_be_mastered': 'Maa-master ang salitang ito!',
    'see_again_very_soon': 'Makikita mo ito muli sa lalong madaling panahon',
    'next_review': 'Susunod na pagsusuri:',
    'cards': 'mga card',
    'spacing_out': 'umiiwas!',
    'hint_example_sentence': 'Pahiwatig - Halimbawang Pangungusap:',
    'hint_try_recall': 'Subukang alalahanin ang kahulugan mula sa kontekstong ito...',
    'try_recall_meaning': 'Subukang alalahanin ang kahulugan mula sa kontekstong ito...',

    // Deck Complete
    'congratulations': 'Binabati kita!!!',
    'deck_completed': 'ay nakumpleto',
    'reset_deck': 'I-reset ang Deck',
    'confirm_reset_deck': 'Sigurado ka bang gusto mong i-reset ang deck na ito?',

    // Flashcard Content Labels
    'meaning': 'Kahulugan',
    'custom_meaning': 'Custom na Kahulugan',
    'examples': 'Mga Halimbawa',
    'words': 'Mga Salita',

    // Loading
    'loading_ai_meanings': 'Maghintay! Ang aming AI ay lumilikha ng personalized na mga kahulugan para sa iyo.',
    'loading_worth_wait': 'Maaaring tumagal ito ng ilang segundo, pero nangako kami na sulit ang paghihintay.',
    'ai_crafting_meanings': 'Maghintay! Ang aming AI ay lumilikha ng personalized na mga kahulugan para sa iyo.',
    'wait_worth_it': 'Maaaring tumagal ito ng ilang segundo, pero nangako kami na sulit ang paghihintay.',

    // Countries
    'country_united_states': 'Estados Unidos',
    'country_united_kingdom': 'United Kingdom',
    'country_canada': 'Canada',
    'country_australia': 'Australia',
    'country_india': 'India',
    'country_china': 'Tsina',
    'country_japan': 'Japan',
    'country_germany': 'Alemanya',
    'country_france': 'Pransya',
    'country_spain': 'Espanya',
    'country_italy': 'Italya',
    'country_brazil': 'Brazil',
    'country_mexico': 'Mexico',
    'country_russia': 'Russia',
    'country_south_korea': 'Timog Korea',
    'country_thailand': 'Thailand',
    'country_malaysia': 'Malaysia',
    'country_vietnam': 'Vietnam',
    'country_bangladesh': 'Bangladesh',
    'country_philippines': 'Pilipinas',
    'country_other': 'Iba pa',

    // Languages
    'lang_english': 'Ingles',
    'lang_spanish': 'Espanyol',
    'lang_french': 'Pranses',
    'lang_german': 'Aleman',
    'lang_chinese': 'Tsino',
    'lang_japanese': 'Hapon',
    'lang_korean': 'Koreano',
    'lang_hindi': 'Hindi',
    'lang_arabic': 'Arabe',
    'lang_russian': 'Ruso',
    'lang_portuguese': 'Portuges',
    'lang_italian': 'Italyano',
    'lang_dutch': 'Dutch',
    'lang_turkish': 'Turko',
    'lang_thai': 'Thai',
    'lang_malay': 'Malay',
    'lang_vietnamese': 'Vietnamese',
    'lang_bengali': 'Bengali',
    'lang_filipino': 'Filipino',
    'lang_other': 'Iba pa',
  };
}
