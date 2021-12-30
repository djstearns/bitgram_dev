
import 'package:bitgram/Configs/layout.dart';
import 'package:bitgram/Utils/helper.dart';
import 'package:bitgram/Widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:bitgram/Services/auth_services.dart';
import 'package:bitgram/Services/users_users_service.dart';
import 'package:bitgram/Widgets/custom_text_form_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:bitgram/Src/Home/contacts_screen.dart';

import 'package:flutter/cupertino.dart';
import 'package:bitgram/Src/contactsPage.dart';

import 'Home/home_screen.dart';
//
// class AddProfileScreen extends StatelessWidget {
//   final String username;
//   final String email;
//   final bool otherBlockedMe;
//   final String chatID;
//   final bool isBlocked;
//   const AddProfileScreen({Key key, this.username, this.email, this.otherBlockedMe, this.chatID, this.isBlocked}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Container(
//           margin: EdgeInsets.all(20),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "Profile Details",
//                 style: headingTextStyle.copyWith(color: primaryColor),
//               ),
//               SizedBox(
//                 height: baseMargin,
//               ),
//               //Text(
//               //  "Username: $username",
//               //  style: highTextStyle.copyWith(color: Colors.black),
//               //),
//               Text(
//                  "Email: Johndoe@gmail.com",
//                  style: highTextStyle.copyWith(color: Colors.black),
//                ),
//               SizedBox(
//                 height: baseMargin,
//               ),
//               Center(
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


class AddProfileScreen extends StatefulWidget {
  const AddProfileScreen({Key key}) : super(key: key);

  @override
  _AddProfileScreenState createState() => _AddProfileScreenState();

}

class _AddProfileScreenState extends State<AddProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController;
  TextEditingController usernameController;
  var currentUserId;
  @override
  void initState() {
    super.initState();

    init();
  }

  void init() async {
    currentUserId = FirebaseAuth.instance.currentUser.uid;
    var userData = await AuthServices.getUserDetails(currentUserId);
    setState(() {
      emailController =
          TextEditingController(text: userData['email'].toString());
      usernameController =
          TextEditingController(text: userData['username'].toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: GestureDetector(
            onTap: () async {

              bool _res = false;
              _res = await Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => AddProfileScreen(

                      )));

              if (_res != null) {
                Navigator.pop(context);
              } else if (_res == null) {
                _res = false;
              }
            },
            child: Text("Add new contact")),
      ),


      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          Helper.toScreen(context,MainWidget());
        }, //end onPress
        label: const Text('Add from phone'),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
      body: Form(
        key: _formKey,
        child: Container(
          margin: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomTextFormField(
                hintText: "Enter an email",
                labelText: "Email",
                controller: emailController,
                validator: (val) {
                  Pattern pattern =
                      r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]"
                      r"{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]"
                      r"{0,253}[a-zA-Z0-9])?)*$";
                  RegExp regex = new RegExp(pattern);
                  if (!regex.hasMatch(val) || val == null)
                    return 'Enter a valid email address';
                  else
                    return null;
                },
              ),
              SizedBox(
                height: baseMargin - 10,
              ),
              SizedBox(
                height: baseMargin * 2,
              ),
              CustomButton(
                text: "Save",
                onTap: () async {
                  if (_formKey.currentState.validate()) {
                    var res = await UseruServices.createFriend(
                        emailController.text);
                    if (res == "Success") {
                      Helper.showSnack(context, "Profile Added Successfully");
                    } else {
                      Helper.showSnack(context, res.toString());
                    }
                  } else {
                    Helper.showSnack(context, "Fill the Fields Correctly");
                  }
                },
              ),
              SizedBox(
                height: baseMargin - 10,
              ),
              // CustomButton(
              //   text: "Cancel",
              //   onTap: () async {
              //       Helper.toReplacementScreen(context, ContactsScreen());
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

