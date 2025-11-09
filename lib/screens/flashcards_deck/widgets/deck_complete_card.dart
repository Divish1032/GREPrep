import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gre_prep/constants/colors.dart';
import 'package:gre_prep/widgets/custom_button.dart';

class DeckCompleteCard extends StatelessWidget {
  final String deckName;
  final Function resetDeck;

  const DeckCompleteCard({super.key, required this.deckName, required this.resetDeck});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      width: double.infinity,
      height: size.height * 0.78,
      margin: EdgeInsets.only(top: size.height * 0.02, left: size.width * 0.02, right: size.width * 0.02),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        // color: Colors.red,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'congratulations'.tr,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 4),
              Text(
                '$deckName ${'deck_completed'.tr}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: size.height * 0.04),

              CustomButton(
                onPressed: () => resetDeck(),
                text: 'reset_deck'.tr,
                borderRadius: 16,
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                backgroundColor: Get.isDarkMode ? AppColors.bgDarkTertiary : Colors.white,
                textColor: Get.isDarkMode ? Colors.white : AppColors.textColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
