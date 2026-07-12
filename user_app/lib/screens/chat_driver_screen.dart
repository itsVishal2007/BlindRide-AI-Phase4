import 'package:blindride_shared/blindride_shared.dart';
import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/chat_message.dart';
import '../models/driver.dart';
import '../services/tts_service.dart';

/// Phase 4 accessible chat screen between the rider and their driver.
///
/// Demo-only: messages are kept in memory for this screen instance and
/// there's no simulated reply, since the goal is a usable, accessible
/// composer + quick-message list rather than a full chat backend. A
/// later phase can back this with a Firestore
/// `rides/{id}/messages` stream without changing this widget's UI.
class ChatDriverScreen extends StatefulWidget {
  const ChatDriverScreen({super.key, this.driver});

  final Driver? driver;

  @override
  State<ChatDriverScreen> createState() => _ChatDriverScreenState();
}

class _ChatDriverScreenState extends State<ChatDriverScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<ChatMessage> _messages = [];

  List<String> _quickMessages(AppLocalizations l10n) => [
        l10n.chatQuickWaiting,
        l10n.chatQuickCallMe,
        l10n.chatQuickAccessibility,
        l10n.chatQuickCannotFind,
      ];

  Future<void> _send(String text) async {
    final String trimmed = text.trim();
    if (trimmed.isEmpty) return;
    setState(() {
      _messages.add(ChatMessage(text: trimmed, fromRider: true));
      _controller.clear();
    });
    final l10n = AppLocalizations.of(context)!;
    await TtsService.instance.speak(
      l10n.chatMessageSentSpoken,
      languageCode: Localizations.localeOf(context).languageCode,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    TtsService.instance.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.driver != null
            ? '${l10n.chatTitle} • ${widget.driver!.name}'
            : l10n.chatTitle),
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (widget.driver == null)
              Padding(
                padding: const EdgeInsets.all(AppDimens.space16),
                child: Text(
                  l10n.chatNoDriver,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            Expanded(
              child: _messages.isEmpty
                  ? Center(
                      child: Text(
                        l10n.chatInputHint,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(AppDimens.space16),
                      itemCount: _messages.length,
                      itemBuilder: (context, index) {
                        final ChatMessage message = _messages[index];
                        return Align(
                          alignment: Alignment.centerRight,
                          child: Semantics(
                            label: '${message.text}, sent at ${message.formattedTime}',
                            child: Container(
                              margin: const EdgeInsets.only(
                                bottom: AppDimens.space12,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppDimens.space16,
                                vertical: AppDimens.space12,
                              ),
                              constraints: const BoxConstraints(maxWidth: 280),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.12),
                                borderRadius:
                                    BorderRadius.circular(AppDimens.radiusMedium),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(message.text),
                                  const SizedBox(height: AppDimens.space4),
                                  Text(
                                    message.formattedTime,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(color: AppColors.textSecondary),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppDimens.space16),
              child: Wrap(
                spacing: AppDimens.space8,
                runSpacing: AppDimens.space8,
                children: [
                  for (final quick in _quickMessages(l10n))
                    ActionChip(
                      label: Text(quick),
                      onPressed: () => _send(quick),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppDimens.space16,
                0,
                AppDimens.space16,
                AppDimens.space16,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      label: l10n.chatInputHint,
                      controller: _controller,
                      hintText: l10n.chatInputHint,
                    ),
                  ),
                  const SizedBox(width: AppDimens.space12),
                  Semantics(
                    button: true,
                    label: l10n.chatSend,
                    child: IconButton.filled(
                      icon: const Icon(Icons.send),
                      onPressed: () => _send(_controller.text),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
