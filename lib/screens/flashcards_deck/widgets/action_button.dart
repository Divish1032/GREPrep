import 'dart:developer';

import 'package:flutter/material.dart';

import '../../../constants/colors.dart';

class AnimatedFlashcardButtons extends StatefulWidget {
  final Function onDoNotKnowTapped;
  final Function onKnowTapped;
  final Function showMeaning;
  final bool isMeaningVisible;

  const AnimatedFlashcardButtons({
    super.key,
    required this.onDoNotKnowTapped,
    required this.onKnowTapped,
    required this.showMeaning,
    required this.isMeaningVisible,
  });

  @override
  State<AnimatedFlashcardButtons> createState() => _AnimatedFlashcardButtonsState();
}

class _AnimatedFlashcardButtonsState extends State<AnimatedFlashcardButtons> with SingleTickerProviderStateMixin {
  late AnimationController _fillController;
  bool _showMeaningButtonActive = false;

  @override
  void initState() {
    super.initState();
    _fillController = AnimationController(vsync: this, duration: const Duration(milliseconds: 3000))
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          setState(() => _showMeaningButtonActive = true);
        }
      });

    // Start the 3 s fill as soon as this widget is built:
    _fillController.forward();
  }

  @override
  void dispose() {
    _fillController.dispose();
    super.dispose();
  }

  void _handleKnowTap() async {
    try {
      widget.onKnowTapped();
      _fillController.reset();
      await Future.delayed(Duration(milliseconds: 700));
      _fillController.forward(from: 0);
    } catch (e) {
      log('Error when deck finish 1 -- $e');
    }
  }

  void _handleDoNotKnowTap() async {
    try {
      widget.onDoNotKnowTapped();
      _fillController.reset();
      await Future.delayed(Duration(milliseconds: 700));
      _fillController.forward(from: 0);
    } catch (e) {
      log('Error when deck finish 2 -- $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    if (!widget.isMeaningVisible) {
      return GestureDetector(
        onTap: () {
          if (_showMeaningButtonActive) {
            _showMeaningButtonActive = false;
            widget.showMeaning();
          }
        },
        child: SizedBox(
          height: 56,
          child: Stack(
            children: [
              Container(
                height: 56,
                decoration: BoxDecoration(
                  color: _showMeaningButtonActive ? AppColors.resumeCardBackgroundColor : Colors.grey.shade500,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
                ),
              ),
              if (!_showMeaningButtonActive)
                AnimatedBuilder(
                  animation: _fillController,
                  builder: (context, child) {
                    final progress = _fillController.value;
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: progress,
                        child: Container(
                          height: 56,
                          decoration: BoxDecoration(
                            color: !_showMeaningButtonActive ? AppColors.resumeCardBackgroundColor : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              SizedBox(
                height: 56,
                child: Center(
                  child: Text(
                    "Show Meaning",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: _showMeaningButtonActive ? Colors.white : Colors.grey.shade300,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.02),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: _handleDoNotKnowTap,
            child: AnimatedContainer(
              height: 56,
              width: size.width * 0.4,
              duration: Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: Color(0xffec6b6e),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
              ),
              child: Center(
                child: Text(
                  "I Didn’t Know",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.white),
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: _handleKnowTap,
            child: AnimatedContainer(
              height: 56,
              width: size.width * 0.4,
              duration: Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: AppColors.resumeCardBackgroundColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
              ),
              child: Center(
                child: Text("I Knew", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
