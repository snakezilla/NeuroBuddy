import 'package:flutter_test/flutter_test.dart';

import 'package:neurobuddy/core/memory/memory_store.dart';

void main() {
  test('saves and loads routine progress', () async {
    final store = MemoryStore.inMemory();
    await store.setProgress('session', 3);
    expect(await store.getProgress('session'), 3);

    await store.setProgress('session', 1);
    expect(await store.getProgress('session'), 1);
  });

  test('returns bounded context ordered oldest first', () async {
    final store = MemoryStore.inMemory();
    for (var i = 0; i < 5; i++) {
      await store.appendMessage(
        sessionId: 's',
        role: 'user',
        content: 'msg $i',
      );
    }

    final context = await store.getContext(sessionId: 's', limit: 3);
    expect(context.map((e) => e.content), ['msg 2', 'msg 3', 'msg 4']);
  });
}
