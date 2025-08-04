import 'package:flutter/material.dart';
import 'package:soxu/utils/app_colors.dart';
import 'package:soxu/utils/app_styles.dart';

class ChatBotView extends StatelessWidget {
  const ChatBotView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    const CircleAvatar(
                      radius: 50,
                      backgroundColor: AppColors.primaryColor,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Welcome to your own\nwellness chatbot: Inti-Mate',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        color: AppColors.blackColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Your trusted companion for exploring\nsexual wellness and intimacy in a safe,\ninclusive space.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.grey700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 40),
                    _buildQuestionButton('Tell me about how kinks',
                        'enhance sexual experience?'),
                    const SizedBox(height: 10),
                    _buildQuestionButton(
                      'What is aftercare,',
                      'why do I need it?',
                    ),
                    const SizedBox(height: 10),
                    _buildQuestionButton(
                      'Do people like cuddles',
                      'or is it a myth?',
                    ),
                  ],
                ),
              ),
            ),
            _buildMessageInput(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionButton(
    String headingText,
    String subText,
  ) {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 20,
      ),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey[200],
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              headingText,
              textAlign: TextAlign.center,
              style: AppTextStyles.custom(
                fontSize: 14,
                color: AppColors.blackColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              subText,
              textAlign: TextAlign.center,
              style: AppTextStyles.custom(
                fontSize: 12,
                color: AppColors.grey700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return Card(
      elevation: 4,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8.0,
        ),
        child: Row(
          children: [
            const Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Write a message...',
                  border: InputBorder.none, // Remove the border
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.emoji_emotions),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.attach_file),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.send),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
