
import 'dart:io';
import 'user_service.dart';
import 'exceptions.dart';

void main() {
  print("=== Welcome to Dart Login System ===");

  while (true) {
    String username = getInput("Enter username (or 'exit' to quit): ");
    if (username.toLowerCase() == 'exit') {
      print("Exiting program. Goodbye!");
      break;
    }

    String password = getInput("Enter password: ");

    try {
      login(username, password);
    } on UserNotFoundException catch (e) {
      print("⚠ Error: $e");
    } on WrongPasswordException catch (e) {
      print("️ Error: $e");
    } catch (e) {
      print(" Unexpected error: $e");
    } finally {
      print(" Login attempt finished.\n");
    }
  }
}
