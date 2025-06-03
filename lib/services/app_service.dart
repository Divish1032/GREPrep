import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:gre_prep/constants/dummy.dart';
import 'package:gre_prep/models/app_user_model.dart';
import 'package:gre_prep/models/app_word_activity_model.dart';
import 'package:gre_prep/models/last_session.dart';
import 'package:gre_prep/services/dio_service.dart';

import '../constants/key.dart';
import '../models/deck_model.dart';
import '../models/word_model.dart';

class AppService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final DioService httpService = DioService();

  Future<AppUser> fetchAppUserDocument(String userId) async {
    final response = await _firestore.collection('users').doc(userId).get();
    return AppUser.fromMap(response.data() ?? {}, userId);
  }

  Stream<AppUser> streamAppUserDocument(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .snapshots()
        .map((response) => AppUser.fromMap(response.data() ?? {}, userId));
  }

  Future<Map<String, AppWordActivity>> fetchAppUserWordActivityDocument(String userId) async {
    final response = await _firestore.collection('user_word_activity').doc(userId).get();
    final data = response.data() ?? {};

    if (data.isNotEmpty) {
      Map<String, AppWordActivity> wordActivities = {};
      data.forEach((key, value) {
        if (value is Map<String, dynamic>) {
          AppWordActivity wordActivity = AppWordActivity.fromMap(value, key);
          if (wordActivity.isNotEmpty) {
            wordActivities.putIfAbsent(key, () => wordActivity);
          }
        }
      });
      return wordActivities;
    }
    return {};
  }

  Stream<Map<String, AppWordActivity>> streamAppUserWordActivityDocument(String userId) {
    return _firestore.collection('user_word_activity').doc(userId).snapshots().map((response) {
      final data = response.data() ?? {};

      if (data.isNotEmpty) {
        Map<String, AppWordActivity> wordActivities = {};
        data.forEach((key, value) {
          if (value is Map<String, dynamic>) {
            AppWordActivity wordActivity = AppWordActivity.fromMap(value, key);
            if (wordActivity.isNotEmpty) {
              wordActivities.putIfAbsent(key, () => wordActivity);
            }
          }
        });
        return wordActivities;
      }
      return {};
    });
  }

  Future<List<Deck>> fetchDecks() async {
    final response = await _firestore.collection('config').doc(configGREWordDecks).get();
    final data = response.data() ?? {};

    if (data.isNotEmpty) {
      List<Deck> decks = [];
      data.forEach((key, value) {
        if (value is Map<String, dynamic>) {
          decks.add(Deck.fromMap(value));
        }
      });
      decks.removeWhere((deck) => deck.isEmpty);
      decks.sort((a, b) => a.sequenceOrder.compareTo(b.sequenceOrder));
      return decks;
    }
    return [];
  }

  Future<LastSession> fetchLastUserSessionData(String userId) async {
    await Future.delayed(Duration(seconds: 1));
    return lastDummySession;
  }

  Future<void> markWordAsKnow(String userId, Word word) async {
    await _firestore.collection('user_word_activity').doc(userId).update({
      '${word.id}.viewed': true,
      '${word.id}.reps': FieldValue.increment(1),
    });
  }

  Future<void> markWordAsDoNotKnow(String userId, Word word) async {
    await _firestore.collection('user_word_activity').doc(userId).update({
      '${word.id}.viewed': true,
      '${word.id}.reps': 0,
    });
  }

  Future<List<Word>> fetchWordMeaningsFromWordList(List<Word> wordsList, String country) async {
    try {
      List<String> wordsText = wordsList.map((a) => a.text.toLowerCase()).toList();
      wordsText.removeWhere((a) => a.isEmpty);

      if (wordsText.isEmpty || country.isEmpty) return [];

      var response = await httpService.post('$backendApiUrl/$fetchListWordsMeaning', {
        "words": wordsText,
        "country": country.toLowerCase(),
      });

      if (response != null && response is List) {
        return wordsList.map((word) {
          final wordResponse = response.firstWhereOrNull((a) => a['word'] == word.text.toLowerCase());
          String? meaning = wordResponse['meaning'];
          String? customMeaning = wordResponse['custom_meaning'];
          List examplesRaw = wordResponse['sentences'] ?? [];
          List<String> examples = examplesRaw.map((a) => a.toString()).toList();

          return meaning != null && customMeaning != null && examples.isNotEmpty
              ? word.copyWith(example: examples, meaning: meaning, customMeaning: customMeaning)
              : word;
        }).toList();
      }
      return [];
    } catch (e) {
      rethrow;
    }
  }
}
