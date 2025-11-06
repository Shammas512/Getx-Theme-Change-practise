import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:hive_me/Hello/g1_getclass.dart';

class G1 extends StatelessWidget {
  G1Getclass hello = Get.put(G1Getclass());
  G1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Center(
            child: Obx(() {
              bool dark = hello.isdart.value;
              return ElevatedButton(
              style: ElevatedButton.styleFrom(
              backgroundColor: dark ? Colors.white : Colors.black,
            ),
                onPressed: () {
                  hello.toggle();
                },
                child: Text("Chnage"),
              
              );

            }),
          ),
        ],
      ),
    );
  }
}
