// dartz has its own Task.
import 'package:dartz/dartz.dart' hide Task;
import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/create_task_params.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/update_task_params.dart';
import 'package:hajjmate/src/features/checklist/domain/repositories/task_repository.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/create_task_use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/update_task_use_case.dart';
import 'package:mocktail/mocktail.dart';

class MockTaskRepository extends Mock implements TaskRepository {}

class FakeTask extends Fake implements Task {}

void main() {
  late MockTaskRepository repository;

  setUpAll(() => registerFallbackValue(FakeTask()));

  setUp(() {
    repository = MockTaskRepository();
    when(
      () => repository.createTask(any()),
    ).thenAnswer((_) async => const Right(unit));
    when(
      () => repository.updateTask(any()),
    ).thenAnswer((_) async => const Right(unit));
  });

  test('creates a trimmed task', () async {
    await CreateTaskUseCase(
      repository,
    ).execute(const CreateTaskParams(groupId: 'g1', title: ' Passport '));

    final task =
        verify(() => repository.createTask(captureAny())).captured.single
            as Task;
    expect(task.title, 'Passport');
    expect(task.doneBy, isEmpty);
  });

  test('refuses a blank title and a user without a group', () async {
    final useCase = CreateTaskUseCase(repository);

    final blank = await useCase.execute(
      const CreateTaskParams(groupId: 'g1', title: '  '),
    );
    final noGroup = await useCase.execute(
      const CreateTaskParams(groupId: 'default', title: 'Passport'),
    );

    expect(blank.isLeft(), isTrue);
    expect(noGroup.isLeft(), isTrue);
    verifyNever(() => repository.createTask(any()));
  });

  test('renaming a task keeps who has done it', () async {
    final task = Task(
      id: 't1',
      groupId: 'g1',
      title: 'Pasport',
      doneBy: const {'u1'},
    );

    await UpdateTaskUseCase(
      repository,
    ).execute(UpdateTaskParams(task: task, title: 'Passport'));

    final saved =
        verify(() => repository.updateTask(captureAny())).captured.single
            as Task;
    expect(saved.title, 'Passport');
    expect(saved.isDoneBy('u1'), isTrue);
  });

  test('saving the same title does not mark the task as edited', () async {
    final task = Task(id: 't1', groupId: 'g1', title: 'Passport');

    await UpdateTaskUseCase(
      repository,
    ).execute(UpdateTaskParams(task: task, title: ' Passport '));

    verifyNever(() => repository.updateTask(any()));
  });
}
