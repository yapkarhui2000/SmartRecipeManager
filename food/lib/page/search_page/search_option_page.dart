import 'package:flutter/material.dart';
import 'package:food/routes/routes_helper.dart';
import 'package:food/utils/dimension.dart';
import 'package:food/widgets/account_widget.dart';
import 'package:food/widgets/app_icon.dart';
import 'package:food/widgets/big_text.dart';
import 'package:get/get.dart';

class SearchOptionPage extends StatelessWidget {
  const SearchOptionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.lightBlue,
        title: Bigtext(
          text: "Search Options",
          size: Dimensions.fontSize26,
          color: Colors.white,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
            vertical: Dimensions.height20, horizontal: Dimensions.width20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              onTap: () {
                 Get.toNamed(RoutesHelper.getSearchPage());
                 
              },
              child: _buildOptionCard(
                icon: Icons.search,
                text: "Search by Name",
              ),
            ),
            SizedBox(height: Dimensions.height20 * 2),
            GestureDetector(
              onTap: () {
                 Get.toNamed(RoutesHelper.getCategoryPage());
                 
              },
              child: _buildOptionCard(
                icon: Icons.category,
                text: "Search by Category",
              ),
            ),
            SizedBox(height: Dimensions.height20 * 2),
            GestureDetector(
              onTap: () {
                Get.toNamed(RoutesHelper.getAdvanceSearchPage());
              },
              child: _buildOptionCard(
                icon: Icons.rice_bowl,
                text: "Advance search",
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard({required IconData icon, required String text}) {
    return Card(
      color: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimensions.radius20),
      ),
      child: Padding(
        padding: EdgeInsets.all(Dimensions.height20),
        child: AccountWidgets(
          appIcon: AppIcon(
            icon: icon,
            backgroundColour: const Color.fromARGB(255, 111, 222, 202),
            iconColour: Colors.white,
            iconSize: Dimensions.height10 * 5 / 2,
            size: Dimensions.height10 * 7,
          ),
          bigtext: Bigtext(text: text),
        ),
      ),
    );
  }
}
