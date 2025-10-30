import 'dart:convert';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart'; // টোকেন সেভ করার জন্য

class AuthController {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email'],
    
    // --- ✅ সঠিক ID (এটি Web Client ID, client_type: 3) ---
    serverClientId: '808328457135-uas92ui0bd4be6e19rvshsaotcv8c9b7.apps.googleusercontent.com', 
  );

  final String _apiUrl = 'https://guptodhan.vercel.app/api/v1/auth/google-login';

  Future<bool> signInWithGoogle() async {
    try {
      // ১. Google Sign-In ফ্লো চালু করা
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        // ইউজার সাইন-ইন ক্যানসেল করেছে
        throw Exception('Google Sign-In Canceled');
      }

      // ২. idToken সংগ্রহ করা
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final String? idToken = googleAuth.idToken;

      if (idToken == null) {
        throw Exception('Could not retrieve Google ID Token');
      }

      // ৩. আপনার ব্যাকএন্ড API-তে idToken পাঠানো
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode({
          'idToken': idToken,
        }),
      );

      // ৪. রেসপন্স হ্যান্ডেল করা
      if (response.statusCode == 200) {
        // সফলভাবে লগইন হয়েছে
        final responseData = jsonDecode(response.body);
        final String accessToken = responseData['data']['accessToken'];
        final user = responseData['data']['user'];

        // (ঐচ্ছিক) টোকেন এবং ইউজার ডেটা সেভ করুন
        // SharedPreferences prefs = await SharedPreferences.getInstance();
        // await prefs.setString('accessToken', accessToken);
        // await prefs.setString('user', jsonEncode(user));

        print('Google Sign-In Successful!');
        print('Access Token: $accessToken');
        print('User: $user');
        
        return true;
      } else {
        // API থেকে error এসেছে
        final errorData = jsonDecode(response.body);
        throw Exception('API Error: ${errorData['message']}');
      }
    } catch (e) {
      print('Google Sign-In Error: $e');
      throw Exception(e.toString()); // আসল error-টি দেখান
    }
  }
}

