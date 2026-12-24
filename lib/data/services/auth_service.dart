import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
AuthService._();

static final FirebaseAuth _auth=FirebaseAuth.instance;
static User? get CurrentUser=>_auth.currentUser;

static Future<void> signUp({required String name, required String email, required String password}) async{


  final result=await _auth.createUserWithEmailAndPassword(email: email, password: password);

  await result.user!.updateDisplayName(name);
}


static Future<void> login({required String email, required String pass}) async{
  final result=await _auth.signInWithEmailAndPassword(email: email, password: pass);
  print(result);
}

}