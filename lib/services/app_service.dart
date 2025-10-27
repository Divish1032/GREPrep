import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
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

  Future<(Map<String, AppWordActivity>, LastSession)> fetchAppUserWordActivityDocument(String userId) async {
    final response = await _firestore.collection('user_word_activity').doc(userId).get();
    final data = response.data() ?? {};

    if (data.isNotEmpty) {
      Map<String, AppWordActivity> wordActivities = {};
      LastSession lastSession = LastSession.fromMap(data['lastSession'] ?? {});
      data.remove('lastSession');
      data.forEach((key, value) {
        if (value is Map<String, dynamic>) {
          AppWordActivity wordActivity = AppWordActivity.fromMap(value, key);
          if (wordActivity.isNotEmpty) {
            wordActivities.putIfAbsent(key, () => wordActivity);
          }
        }
      });
      return (wordActivities, lastSession);
    }
    return (<String, AppWordActivity>{}, LastSession.empty);
  }

  Future<Map<String, dynamic>> fetchAppConstants() async {
    final response = await _firestore.collection('config').doc('app_constants').get();
    final data = response.data() ?? {};

    return data;
  }

  Stream<(Map<String, AppWordActivity>, LastSession)> streamAppUserWordActivityDocument(String userId) {
    return _firestore.collection('user_word_activity').doc(userId).snapshots().map((response) {
      final data = response.data() ?? {};

      if (data.isNotEmpty) {
        Map<String, AppWordActivity> wordActivities = {};
        LastSession lastSession = LastSession.fromMap(data['lastSession'] ?? {});
        data.remove('lastSession');

        data.forEach((key, value) {
          if (value is Map<String, dynamic>) {
            AppWordActivity wordActivity = AppWordActivity.fromMap(value, key);
            if (wordActivity.isNotEmpty) {
              wordActivities.putIfAbsent(key, () => wordActivity);
            }
          }
        });
        return (wordActivities, lastSession);
      }
      return (<String, AppWordActivity>{}, LastSession.empty);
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

  Future<List<String>?> fetchAppUserDeckOrderDocument(String userId, String deckId) async {
    final response = await _firestore.collection('user_deck_order').doc(userId).get();

    final data = response.data() ?? {};

    List? wordIdsRaw = data[deckId];
    return wordIdsRaw?.map((a) => a.toString()).toList();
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

  Future<void> updateLastSessionData(String userId, Deck deck, int viewed, {bool resetLastSession = false}) async {
    await _firestore.collection('user_word_activity').doc(userId).update({
      'lastSession':
          !resetLastSession
              ? {
                'deckId': deck.id,
                'deckName': deck.deckName,
                'viewed': viewed,
                'totalWords': deck.wordCount,
                'lastActivity': FieldValue.serverTimestamp(),
              }
              : null,
    });
  }

  Future<List<Word>> fetchWordMeaningsFromWordList(List<Word> wordsList, String country) async {
    try {
      List<String> wordsText = wordsList.map((a) => a.text.toLowerCase()).toList();
      wordsText.removeWhere((a) => a.isEmpty);

      if (wordsText.isEmpty || country.isEmpty) return [];

      String token = await FirebaseAuth.instance.currentUser?.getIdToken() ?? '';

      if (token.isEmpty) {
        throw ('Invalid authorization given. Please try again');
      }

      var response = await httpService.post(
        '$backendApiUrl/$fetchListWordsMeaning',
        {"words": wordsText, "country": country.toLowerCase()},
        headers: {'Authorization': 'Bearer $token'},
      );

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

  Future<void> saveDeckOrder(String userId, List<String> wordOrder, String deckId) async {
    await _firestore.collection('user_deck_order').doc(userId).update({deckId: wordOrder});
  }

  Future<void> resetDeck(String userId, List<String> wordIds, String deckId) async {
    Map<String, dynamic> resetWordActivity = {};
    for (var word in wordIds) {
      resetWordActivity.putIfAbsent(word, () => null);
    }
    await Future.wait([
      _firestore.collection('user_deck_order').doc(userId).update({deckId: null}),
      _firestore.collection('user_word_activity').doc(userId).update({...resetWordActivity}),
    ]);
  }
}
