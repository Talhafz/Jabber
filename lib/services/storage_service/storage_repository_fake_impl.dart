import 'dart:io';

import 'package:jabber/models/user.dart';
import 'package:jabber/models/message.dart';
import 'package:jabber/models/user_presentation.dart';
import 'package:jabber/services/storage_service/storage_repository.dart';
import 'package:flutter/foundation.dart';

class StorageServiceFakeImpl implements StorageRepository {
  @override
  Stream<List<UserPresentation>> fetchFirstUsers(
      {String userId, int maxLength}) async* {
    await Future.delayed(Duration(seconds: 1));
  }

  @override
  Future<User> fetchProfileUser([String userId]) async {
    return User(
      userId: "12345",
      name: 'Talha Fiaz',
      email: 'talhabsit@gmail.com',
      imageType: ImageType.assets,
      imgUrl: 'assets/images/avatars/avatar1.png',
    );
  }

  @override
  Future<void> saveProfileUser(User user) {
    throw UnimplementedError();
  }

  @override
  Stream<List<Message>> fetchFirstMessages(
      {@required String userId,
      @required String friendId,
      @required int maxLength}) async* {
    await Future.delayed(Duration(milliseconds: 500));
    yield fakeMessages;
  }

  List<Message> fakeMessages = [];
  static List<User> fakeUsers = [
    User(
      userId: "1",
      name: 'Talha Fiaz',
      email: 'talhabsit@gmail.com',
      imageType: ImageType.assets,
      imgUrl: 'assets/images/avatars/avatar1.png',
    ),
  ];

  @override
  Future<User> updateProfileNameAndImage(
      {String userId, String name, File photo, String imgUrl}) {
    throw UnimplementedError();
  }

  @override
  Future<void> sendMessage({String message, String userId, String friendId}) {
    throw UnimplementedError();
  }

  @override
  Future<void> markMessageSeen(String userID, String friendID) {
    throw UnimplementedError();
  }

  @override
  Future<List<Message>> fetchNextMessages(
      {@required String userId,
      @required String friendId,
      @required int maxLength,
      @required int firstMessagesLength}) {
    throw UnimplementedError();
  }

  @override
  Future<List<UserPresentation>> searchByName({String userId, String name}) {
    throw UnimplementedError();
  }
}
