import 'package:flutter/material.dart';
import 'package:waiter_app/presentation/pages/home_page.dart';

class PasscodePage extends StatefulWidget {
  final String userName;
  const PasscodePage({super.key, required this.userName});

  @override
  State<PasscodePage> createState() => _PasscodePageState();
}

class _PasscodePageState extends State<PasscodePage> {
  final int passcodeLength = 6;
  String input = '';

  void onKeyTap(String value) {
    if (input.length < passcodeLength) {
      setState(() => input += value);

      if (input.length == passcodeLength) {
        Future.delayed(const Duration(milliseconds: 200), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomePage()),
          );
        });
      }
    }
  }

  void onBackspace() {
    if (input.isNotEmpty) {
      setState(() => input = input.substring(0, input.length - 1));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/login.png',
            fit: BoxFit.cover,
            color: Colors.white.withOpacity(0.88),
            colorBlendMode: BlendMode.modulate,
          ),
          SafeArea(
            child: Column(
              children: [
                const Spacer(),

                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Pass Code",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(passcodeLength, (i) {
                        bool filled = i < input.length;
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: filled ? Colors.black : Colors.transparent,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.grey.shade400,
                              width: 1.4,
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 40),
                    _buildRow(['1', '2', '3']),
                    const SizedBox(height: 10),
                    _buildRow(['4', '5', '6']),
                    const SizedBox(height: 10),
                    _buildRow(['7', '8', '9']),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(width: 110),
                        _NumPadButton(
                          label: '0',
                          onTap: () => onKeyTap('0'),
                        ),
                        const SizedBox(width: 8),
                        _NumPadButton(
                          icon: Icons.backspace_outlined,
                          onTap: onBackspace,
                        ),
                      ],
                    ),
                  ],
                ),

                const Spacer(), 

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4D46E6),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: input.length == passcodeLength
                          ? () => Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const HomePage()),
                              )
                          : null,
                      child: const Text(
                        "Log In",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(List<String> keys) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var key in keys)
          _NumPadButton(
            label: key,
            onTap: () => onKeyTap(key),
          ),
      ],
    );
  }
}

class _NumPadButton extends StatelessWidget {
  final String? label;
  final IconData? icon;
  final VoidCallback onTap;

  const _NumPadButton({
    this.label,
    this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Center(
            child: label != null
                ? Text(
                    label!,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  )
                : Icon(icon, size: 24, color: Colors.black87),
          ),
        ),
      ),
    );
  }
}
