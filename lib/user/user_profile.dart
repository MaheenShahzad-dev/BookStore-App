import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:AppBookStore/Auth/login.dart';
import 'package:AppBookStore/user/user_order_history.dart';
import 'package:AppBookStore/utils/utils.dart';

class Userprofile extends StatefulWidget {
   Userprofile({super.key});

  @override
  State<Userprofile> createState() => _UserprofileState();
}

class _UserprofileState extends State<Userprofile> {
 final user = FirebaseAuth.instance.currentUser;

 var userData={};

 void logout(context) async{
try{
   await FirebaseAuth.instance.signOut();
   Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage(),));
}
catch(e){
  Utils.showMessage(context, e);
}
 }
 
Future getUserData() async {

  try{
     final id = FirebaseAuth.instance.currentUser!.uid;
  final instance = FirebaseFirestore.instance;
  final data = await instance.collection('users').doc(id).get();

  if (data.exists) {

 
   setState(() {
        userData = data.data() as Map;
   });
 
   
  }
 
}
  catch(e){
    print("Error: $e");
  }
}





@override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUserData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          "My Profile", 
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18, letterSpacing: 0.5),
        ),
        centerTitle: true, 
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
        
         
           PopupMenuButton<String>(
color: Colors.white,
  offset: const Offset(0, 50),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  icon: const Icon(Icons.more_vert, color: Colors.black87),
  onSelected: (value) {
    if (value == "Logout") {
      logout(context);
    }
  },
  itemBuilder: (context) => [
    const PopupMenuItem<String>(
      value: "Logout",
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(Icons.exit_to_app, color: Colors.red),
        title: Text('Logout', style: TextStyle(color: Colors.red)),
      ),
    ),
  ],
)

          
        ],
      ),
      body: userData.isEmpty
          ? const Center(child: CircularProgressIndicator(color: Colors.amber))
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Summary Section
                  Center(
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.amber.withValues(alpha:0.2),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              )
                            ],
                          ),
                          child: CircleAvatar(
                            backgroundColor: Colors.amber[50],
                            radius: 46,
                            child: Icon(Icons.person_rounded, size: 50, color: Colors.amber[800]),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          userData['name'] ?? 'User Name',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          user?.email ?? '',
                          style: TextStyle(fontSize: 14, color: Colors.grey[600], fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Information Label
                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 8),
                    child: Text(
                      "PERSONAL INFORMATION",
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey[500], letterSpacing: 1),
                    ),
                  ),

                  // Information Group Box
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha:0.03),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildProfileRow(
                          icon: Icons.person_outline_rounded,
                          title: "Full Name",
                          value: userData['name'] ?? 'Not Provided',
                        ),
                        Divider(height: 1, color: Colors.grey[100], indent: 56),
                        _buildProfileRow(
                          icon: Icons.email_outlined,
                          title: "Email Address",
                          value: userData['email'] ?? 'Not Provided',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Actions Section Label
                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 8),
                    child: Text(
                      "ACTIVITY",
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey[500], letterSpacing: 1),
                    ),
                  ),

                  // History Row Button
                  InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => UserOrderHistory()));
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha:0.03),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.amber[50],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(Icons.shopping_bag_outlined, color: Colors.amber[800], size: 22),
                          ),
                          const SizedBox(width: 16),
                          const Text(
                            "View Order History",
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.black87),
                          ),
                          const Spacer(),
                          Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey[400]),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildProfileRow({required IconData icon, required String title, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.grey[700], size: 22),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 12, color: Colors.grey[500], fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.black87),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
