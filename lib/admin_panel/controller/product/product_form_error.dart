import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';

String productFormErrorMessage(Object error) {
  if (error is FirebaseException) {
    switch (error.code) {
      case 'permission-denied':
      case 'unauthorized':
        return 'You do not have permission to save this product.';
      case 'unavailable':
      case 'network-request-failed':
        return 'Connection failed. Check your internet and try again.';
      case 'not-found':
        return 'This product no longer exists.';
      case 'quota-exceeded':
        return 'Storage limit reached. Please contact support.';
      default:
        return 'Could not save the product. Please try again.';
    }
  }

  if (error is PlatformException) {
    return error.message ?? 'The image operation could not be completed.';
  }

  return 'Could not save the product. Please try again.';
}
