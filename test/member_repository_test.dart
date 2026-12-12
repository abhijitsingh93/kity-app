import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';

void main() {
  test('stores editable member details locally', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final repository = MemberRepository(database);
    final member = MemberRecord(
      id: 'member-1',
      name: '  Asha Singh  ',
      phone: '9876543210',
      upiId: 'asha@upi',
      notes: 'Prefers WhatsApp',
      nominee: 'Ravi Singh',
      reference: 'Ravi',
      createdAt: DateTime(2026, 12, 1),
    );

    await repository.save(member);
    final stored = await repository.findById(member.id);

    expect(stored?.name, 'Asha Singh');
    expect(stored?.phone, member.phone);
    expect(stored?.upiId, member.upiId);
    expect(stored?.notes, member.notes);
    expect(stored?.nominee, member.nominee);
    expect(stored?.reference, member.reference);
  });

  test('rejects a member without a name', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final repository = MemberRepository(database);

    await expectLater(
      repository.save(
        MemberRecord(id: 'invalid', name: '  ', createdAt: DateTime(2026)),
      ),
      throwsArgumentError,
    );
    expect(await repository.getAll(), isEmpty);
  });
}
