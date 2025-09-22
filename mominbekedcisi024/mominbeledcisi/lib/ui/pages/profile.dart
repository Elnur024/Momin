import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widgets/profile_widget.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProfileWidget(
          imagePath: '',
          onClicked: () {},
        ),
        const SizedBox(height: 24),
        Center(
            child: Text('İstifadəçi adı', style: TextStyle(
                fontWeight: FontWeight.bold
            ),)),
        const SizedBox(height: 12),
        Center(child: ElevatedButton(
          style: ButtonStyle(
              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18.0)
                  )
              )
          ),
          child: Text('PROFİLƏ DÜZƏLİŞ ET', style: TextStyle(color: Colors.white),),
          onPressed: (){},
        )),
        const SizedBox(height: 24),

      ],
    );
  }
}
