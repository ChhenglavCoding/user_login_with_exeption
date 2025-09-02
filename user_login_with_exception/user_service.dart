
import 'exceptions.dart';
import 'dart:io';

// Mock user database
Map<String, String> users = {
  "admin": "admin",
  "chhenglav": "12345",

};

// Login function
void login(String username, String password) {
  if (!users.containsKey(username)) {
    throw UserNotFoundException("User '$username' does not exist.");
  }

  if (users[username] != password) {
    throw WrongPasswordException("Incorrect password for user '$username'.");
  }

  print(" User '$username' logged in successfully!");
}

// Function to get user input safely
String getInput(String prompt) {
  stdout.write(prompt);
  String? input = stdin.readLineSync();
  return input ?? "";
}
