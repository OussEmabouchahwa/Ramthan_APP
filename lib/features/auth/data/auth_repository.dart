import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/firebase/firebase_setup.dart';
import '../../profile/data/user_data.dart';

/// Error with a message the user can read.
class AuthException implements Exception {
  const AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Sign in / sign up / sign out with Firebase Auth.
class AuthRepository {
  FirebaseAuth get _auth => FirebaseAuth.instance;

  /// Is someone signed in (with an account or as a Firebase guest)?
  bool get isSignedIn => FirebaseSetup.isReady && _auth.currentUser != null;

  /// The current user, or [AppUser.guest].
  AppUser get currentUser {
    final user = FirebaseSetup.isReady ? _auth.currentUser : null;
    if (user == null || user.isAnonymous) return AppUser.guest;

    final email = user.email ?? '';
    return AppUser(
      id: user.uid,
      fullName: user.displayName ?? email.split('@').first,
      email: email,
    );
  }

  /// Firebase uid, or null when there is none.
  String? get userId => isSignedIn ? _auth.currentUser!.uid : null;

  Future<void> signIn(String email, String password) => _run(() async {
    _checkFields(email, password);
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  });

  /// Creates the account + its document in Firestore (users/{uid}).
  Future<void> signUp(String email, String password) => _run(() async {
    _checkFields(email, password);
    final result = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = result.user!;
    final name = email.trim().split('@').first;
    await user.updateDisplayName(name);
    await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
      'name': name,
      'email': user.email,
      'createdAt': FieldValue.serverTimestamp(),
    });
  });

  /// "المتابعة بدون حساب". Without Firebase, nothing to do.
  Future<void> continueAsGuest() async {
    if (!FirebaseSetup.isReady) return;
    await _run(_auth.signInAnonymously);
  }

  Future<void> resetPassword(String email) => _run(() async {
    if (email.trim().isEmpty) {
      throw const AuthException('اكتب بريدك الإلكتروني أولًا.');
    }
    await _auth.sendPasswordResetEmail(email: email.trim());
  });

  Future<void> signOut() async {
    if (FirebaseSetup.isReady) await _auth.signOut();
  }

  // ----------------------------------------------------------------

  static void _checkFields(String email, String password) {
    if (email.trim().isEmpty || password.isEmpty) {
      throw const AuthException('اكتب البريد الإلكتروني وكلمة المرور.');
    }
  }

  /// Runs a Firebase call and turns its errors into Arabic messages.
  Future<void> _run(Future<void> Function() action) async {
    if (!FirebaseSetup.isReady) {
      throw const AuthException(
        'الحسابات غير مفعّلة بعد. يمكنك المتابعة بدون حساب.',
      );
    }
    try {
      await action();
    } on FirebaseAuthException catch (e) {
      throw AuthException(_messageFor(e.code));
    }
  }

  static String _messageFor(String code) => switch (code) {
    'invalid-email' => 'البريد الإلكتروني غير صحيح.',
    'user-not-found' ||
    'wrong-password' ||
    'invalid-credential' => 'البريد الإلكتروني أو كلمة المرور غير صحيحة.',
    'email-already-in-use' => 'هذا البريد مستعمل. سجّل الدخول بدلًا من ذلك.',
    'weak-password' => 'كلمة المرور ضعيفة (6 أحرف على الأقل).',
    'network-request-failed' => 'تعذّر الاتصال بالإنترنت.',
    'too-many-requests' => 'محاولات كثيرة. انتظر قليلًا ثم حاول.',
    _ => 'حدث خطأ ($code). حاول مرة أخرى.',
  };
}
