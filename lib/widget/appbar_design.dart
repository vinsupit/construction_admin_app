import 'package:construction_admin/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppBarDesign extends StatefulWidget implements PreferredSizeWidget {
  final void Function()? onTap;
  final String text;
  final bool? showDrawerIcon;

  const AppBarDesign({
    super.key,
    this.onTap,
    required this.text,
    this.showDrawerIcon,
  });

  @override
  State<AppBarDesign> createState() => _AppBarDesignState();

  @override
  Size get preferredSize => const Size.fromHeight(80);
}

class _AppBarDesignState extends State<AppBarDesign> {
  bool press = false;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 80,
      backgroundColor: const Color(0XFF16085c),
      leading: widget.showDrawerIcon == null
          ? IconButton(
        icon: const Icon(
          Icons.arrow_back_ios_new,
          color: Colors.white,
        ),
        onPressed: () {
          Navigator.pop(context);
        },
      )
          : null,
      title: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.text,
              style: const TextStyle(color: Colors.white),
            ),
            if (widget.showDrawerIcon != null) IconButton(onPressed: (){
             _showDropdownDialog();
           }, icon:Icon( Icons.logout,color: Colors.white,)) ,
          ],
        ),
      ),
    );
  }

  void _showDropdownDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return    AlertDialog(
          backgroundColor: Colors.white,
          shape: const RoundedRectangleBorder(),
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Confirmation',style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 18
              ),),
              SizedBox(height: 20,),
              Text('Are your sure you want to logout this app?',style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16
              ),),
            ],
          ),

          actions: [
            OutlinedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ButtonStyle(
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
              ),
              child: const Text(
                'Cancel',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                prefs.clear();
                Navigator.pushNamedAndRemoveUntil(context,
                    ConstructionAdminRoutes.loginRoute, (route) => false);
                },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<Color>(
                    const Color.fromARGB(255, 18, 19, 82)),
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
              ),
              child: const Text('Logout'),
            ),
          ],
        ) ;
      },
    );
  }




}
