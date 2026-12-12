import '../../core/domain/money.dart';

enum ReminderLanguage { english, hinglish, punjabi }

class ReminderTemplate {
  const ReminderTemplate({required this.language, required this.template});

  final ReminderLanguage language;
  final String template;

  String render({
    required String memberName,
    required String kittyName,
    required String month,
    required int duePaise,
    String? upiId,
  }) {
    final due = Money.fromPaise(duePaise).format();
    return template
        .replaceAll('{memberName}', memberName)
        .replaceAll('{kittyName}', kittyName)
        .replaceAll('{month}', month)
        .replaceAll('{dueAmount}', due)
        .replaceAll('{upiId}', upiId?.trim().isNotEmpty == true ? upiId!.trim() : 'not available');
  }
}

class ReminderService {
  const ReminderService();

  ReminderTemplate template(ReminderLanguage language) {
    return ReminderTemplate(
      language: language,
      template: switch (language) {
        ReminderLanguage.english =>
          'Hello {memberName}, your {kittyName} installment for {month} is {dueAmount}. UPI: {upiId}.',
        ReminderLanguage.hinglish =>
          'Namaste {memberName}, {kittyName} ki {month} installment {dueAmount} hai. UPI: {upiId}.',
        ReminderLanguage.punjabi =>
          'Sat Sri Akal {memberName}, {kittyName} di {month} installment {dueAmount} hai. UPI: {upiId}.',
      },
    );
  }
}
