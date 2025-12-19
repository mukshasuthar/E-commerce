import 'package:ecommerce/ui/screens/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../widgets/misc/custom_appbar.dart';
import '../../widgets/misc/title_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  User? user;
  String idToken = "";

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  Future<void> getUserData() async {
    user = FirebaseAuth.instance.currentUser;


    if (user != null) {
      String? token = await user!.getIdToken();

      setState(() {
        idToken = token!;
      });

      print("ID Token: $idToken");
    }
  }

  // Future<void> logout(BuildContext context) async {
  //   await FirebaseAuth.instance.signOut();

  //   Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  // }

  // Future<void> logout(BuildContext context) async {
  //   await FirebaseAuth.instance.signOut();
  //   Navigator.of(context).pushAndRemoveUntil(
  //     MaterialPageRoute(builder: (context) => const LoginScreen()),
  //     (Route<dynamic> route) => false,
  //   );
  // }  

  Future<void> logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.of(
      context,
      rootNavigator: true,
    ).pushNamedAndRemoveUntil(LoginScreen.routeName, (route) => false);
  }


  Widget buildProfileItem({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              fontFamily: 'metropolis',
            ),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey.shade600,
              fontFamily: 'metropolis',
            ),
          ),
          trailing: SvgPicture.asset("assets/icons/right_icon.svg"),
          onTap: onTap,
        ),
        const Divider(height: 10, color: Color.fromRGBO(155, 155, 155, 0.1)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        showBack: false,
        showSearch: true,
        leftIcon: "assets/icons/Chevron.svg",
        searchIcon: "assets/icons/baseline-search-24px.svg",
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(0),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle(title: 'My profile'),
              const SizedBox(height: 15),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: CircleAvatar(
                      radius: 34,
                      backgroundImage: user?.photoURL != null
                          ? NetworkImage(user!.photoURL!)
                          : AssetImage("assets/images/profile.png"),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.displayName ?? "Name",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          user?.email ?? "Email",
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          idToken.isNotEmpty ? idToken : "IdToken",
                          maxLines: 3,
                          softWrap: true,
                          overflow:TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.blue,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),

              buildProfileItem(
                title: "My orders",
                subtitle: "Already have 12 orders",
                onTap: () {},
              ),
              buildProfileItem(
                title: "Shipping addresses",
                subtitle: "3 addresses",
                onTap: () {},
              ),
              buildProfileItem(
                title: "Payment methods",
                subtitle: "Visa  **34",
                onTap: () {},
              ),
              buildProfileItem(
                title: "Promocodes",
                subtitle: "You have special promocodes",
                onTap: () {},
              ),
              buildProfileItem(
                title: "My reviews",
                subtitle: "Reviews for 4 items",
                onTap: () {},
              ),

              buildProfileItem(
                title: "Settings",
                subtitle: "Notifications, password",
                onTap: () {},
              ),
              buildProfileItem(
                title: "Logout",
                subtitle: "Sign out from your account",
                onTap: () {
                  logout(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}