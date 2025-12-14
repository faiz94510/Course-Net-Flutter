import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_colors.dart';
import 'package:flutter_application_1/style_font_custom.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.primaryColor,
        leading: Icon(
          FontAwesomeIcons.addressCard,
          color: Color(0xFFFFFFFF), // full opacity
        ),
        title: Text(
          "Home Page",
          style: styleBigTitleFont(),
        ), // opsional, tapi biasanya AppBar ada title
        actions: [
          Padding(
            padding: const EdgeInsets.only(
              right: 16.0,
            ), // jarak 16px dari tepi kanan
            child: Icon(Icons.notifications, color: Colors.white),
          ),
        ],
      ),
      body: Container(
        color: Colors.amber,
        height: MediaQuery.sizeOf(context).height / 2,
        padding: EdgeInsets.all(20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.red,
            border: Border.all(color: Colors.black, width: 10),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: EdgeInsetsGeometry.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Icon(Icons.star),
                Icon(Icons.star),
                Stack(
                  clipBehavior: Clip.none, // supaya badge bisa keluar dari icon
                  children: [
                    Icon(Icons.notifications, size: 30), // icon utama
                    // badge
                    Positioned(
                      right: -2, // posisi horizontal, sesuaikan
                      top: -2, // posisi vertical, sesuaikan
                      child: Container(
                        padding: EdgeInsets.all(4), // ukuran badge
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.red, // warna badge
                        ),
                        constraints: BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Center(
                          child: Text(
                            "2",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      // body: Center(
      //   child: ListView(
      //     scrollDirection: Axis.horizontal,
      //     children: [
      //       Image.asset(
      //         'assets/images/course_net_logo.png',
      //         height: 400,
      //         width: double.infinity,
      //         fit: BoxFit.contain,
      //       ),
      //       SizedBox(height: 10),
      //       Image.network(
      //         'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSK8OZ219R3ahx0qaoc7Uf0jwLXdYYkuq4m7Q&s',
      //         height: 400,
      //         width: double.infinity,
      //         fit: BoxFit.contain
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
