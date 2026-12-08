// dartz has its own Task.
import 'package:dartz/dartz.dart' hide Task;
import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/features/auth/domain/entities/hajji.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/set_task_done_params.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/set_task_done_use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/watch_tasks_use_case.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/my_tasks_bloc.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/my_tasks_event.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/my_tasks_state.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_id_params.dart';
import 'package:hajjmate/src/shared/models/no_params.dart';
import 'package:mocktail/mocktail.dart';

class MockGetCurrentUser extends Mock implements GetCurrentUserUseCase {}

class MockWatchTasks extends Mock implements WatchTasksUseCase {}

class MockSetTaskDone extends Mock implements SetTaskDoneUseCase {}

void main() {
  const hajji = Hajji(
    id: 'u1',
    name: 'Rahim',
    phone: '01700000000',
    email: 'rahim@example.com',
    groupId: 'g1',
  );

  test('shows my progress and unticks a done task', () async {
    final getUser = MockGetCurrentUser();
    final watchTasks = MockWatchTasks();
    final setDone = MockSetTaskDone();
    final done = Task(
      id: 't1',
      groupId: 'g1',
      title: 'Passport',
      doneBy: const {'u1'},
    );
    final open = Task(id: 't2', groupId: 'g1', title: 'Ihram');
    const params = SetTaskDoneParams(taskId: 't1', userId: 'u1', isDone: false);
    when(
      () => getUser.execute(const NoParams()),
    ).thenAnswer((_) async => const Right(hajji));
    when(
      () => watchTasks.execute(const GroupIdParams(groupId: 'g1')),
    ).thenAnswer((_) => Stream.value(Right([done, open])));
    when(
      () => setDone.execute(params),
    ).thenAnswer((_) async => const Right(unit));
    final bloc = MyTasksBloc(getUser, watchTasks, setDone);

    bloc.add(const MyTasksStarted());
    final ready = await bloc.stream.firstWhere(
      (state) => state.status == MyTasksStatus.ready,
    );
    bloc.add(MyTaskToggled(done));
    await bloc.close();

    expect(ready.doneCount, 1);
    verify(() => setDone.execute(params)).called(1);
  });
}
