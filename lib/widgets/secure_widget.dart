import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SecureWidget extends StatefulWidget {
  final Widget child;
  final String warningMessage;

  const SecureWidget({
    Key? key,
    required this.child,
    this.warningMessage = 'Contenido protegido',
  }) : super(key: key);

  @override
  _SecureWidgetState createState() => _SecureWidgetState();
}

class _SecureWidgetState extends State<SecureWidget> {
  bool _isSecure = true;

  @override
  Widget build(BuildContext context) {
    if (!_isSecure) {
      return Container(
        color: Colors.black,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.security,
                size: 64,
                color: Colors.white,
              ),
              SizedBox(height: 16),
              Text(
                widget.warningMessage,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return widget.child;
  }
}