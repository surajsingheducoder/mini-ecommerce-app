import 'package:flutter/material.dart';
import 'package:miniecommerce/core/theme/app_colors.dart';
import 'package:provider/provider.dart';
import '../../controller/internet_provider.dart';

class InternetWrapper extends StatelessWidget {
  final Widget child;

  const InternetWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Consumer<InternetProvider>(
      builder: (context, internet, _) {

        if (!internet.isConnected) {
          return Scaffold(
            backgroundColor: AppColors.white,
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.signal_wifi_statusbar_connected_no_internet_4,
                      size: 60, color: Colors.black54),
                  SizedBox(height: 20,),
                  Text("No Internet Connection", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w500),),
                  Text("Please Check your connection", textAlign: TextAlign.center,),
                ],
              ),
            ),
          );
        }

        return child;
      },
    );
  }
}
