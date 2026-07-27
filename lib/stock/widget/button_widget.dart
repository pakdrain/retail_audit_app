import 'package:flutter/material.dart';
import 'colors.dart';

class Buttons extends StatelessWidget {
  final VoidCallback onSubmit;
  final VoidCallback onCancel;
  final bool isLoading;
  final String submitName; // name for submit button
  final String cancelName; // name for cancel button

  Buttons({
    super.key,
    required this.onSubmit,
    required this.onCancel,
    required this.isLoading,
    this.submitName = 'Save',
    this.cancelName = 'Cancel',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SizedBox(
            height: 40,
            width: 120,
            child: isLoading
                ? const Center(
              child: SizedBox(
                  height: 30,
                  width: 30,
                  child: CircularProgressIndicator()),
            )
                : ReusableButton(
              onPressed: onSubmit,
              name: submitName,
              color: ConstColors.orange,
            ),
          ),
          SizedBox(
            height: 40,
            width: 120,
            child: ReusableButton(
              onPressed: onCancel,
              name: cancelName,
              color: ConstColors.orange,
            ),
          ),
        ],
      ),
    );
  }
}

class ReusableButton extends StatelessWidget {
  final String name;
  final Widget? icon;
  final Color color;
  final VoidCallback? onPressed;

  const ReusableButton({
    super.key,
    required this.name,
    this.icon,
    required this.color,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.fromLTRB(6, 3, 0, 3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        side: const BorderSide(color: Colors.white, width: 3),
        backgroundColor: ConstColors.yellowColor,
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            icon!,
            const SizedBox(width: 5),
          ],
          Text(
            name,
            style: const TextStyle(
                color: ConstColors.black, fontSize: 18, fontFamily: 'avenirMedium.ttf'),
          ),
        ],
      ),
    );
  }
}
