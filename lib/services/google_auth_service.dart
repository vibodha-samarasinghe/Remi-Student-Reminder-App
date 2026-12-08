import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';


class GoogleAuthService {


  final FirebaseAuth _auth = FirebaseAuth.instance;


  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;



  Future<User?> signInWithGoogle() async {


    try {


      await _googleSignIn.initialize();



      final GoogleSignInAccount googleUser =
          await _googleSignIn.authenticate();



      final GoogleSignInAuthentication googleAuth =
          googleUser.authentication;



      final credential =
          GoogleAuthProvider.credential(

            idToken: googleAuth.idToken,

          );



      UserCredential userCredential =
          await _auth.signInWithCredential(credential);



      return userCredential.user;



    } catch(e){


      print("Google Sign In Error: $e");


      return null;


    }

  }





  Future<void> signOut() async {


    await _googleSignIn.signOut();

    await _auth.signOut();


  }




  User? get currentUser => _auth.currentUser;


}