import '../../../core/memory/memory_store.dart';
import '../../../core/models/routine.dart';

class RoutineRepository {
  RoutineRepository(this._memoryStore, {this.sessionId = 'default_session'});

  final MemoryStore _memoryStore;
  final String sessionId;

  Future<Routine> loadRoutine() async {
    return brushTeethRoutine;
  }

  Future<int> loadProgress() async {
    final index = await _memoryStore.getProgress(sessionId);
    return index ?? 0;
  }

  Future<void> saveProgress(int stepIndex) {
    return _memoryStore.setProgress(sessionId, stepIndex);
  }
}
