import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/extentions/space_extention.dart';
import 'package:food_app/core/widgets/app_button.dart';
import 'package:food_app/core/widgets/app_text_field.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Support'),
        backgroundColor: AppColors.yellowBase,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'How can we help?',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          8.heightBox,
          const Text(
            'Send a message and our demo support team will respond.',
          ),
          24.heightBox,
          AppTextField(
            hintText: 'Describe your issue',
            controller: _messageController,
            maxLines: 5,
          ),
          16.heightBox,
          AppButton(
            text: 'Send message',
            backgroundColor: AppColors.orangeBase,
            textColor: Colors.white,
            onPressed: () {
              if (_messageController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please enter a message')),
                );
                return;
              }
              _messageController.clear();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Message sent successfully')),
              );
            },
          ),
          24.heightBox,
          const ListTile(
            leading: Icon(Icons.email_outlined, color: AppColors.orangeBase),
            title: Text('support@yumquick.app'),
          ),
          const ListTile(
            leading: Icon(Icons.phone_outlined, color: AppColors.orangeBase),
            title: Text('+92 300 1234567'),
          ),
        ],
      ),
    );
  }
}
