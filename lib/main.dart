import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() {
  runApp(const WithPrototypeApp());
}

enum CatEmotion { happy, hungry, sleepy, lonely, tired }

enum CareType { feeding, water, litter, play, medicine }

enum RecordType { feeding, water, litter, health, behavior, photo }

enum MemberRole { primary, partner }

extension CatEmotionLabel on CatEmotion {
  String get label {
    switch (this) {
      case CatEmotion.happy:
        return '행복';
      case CatEmotion.hungry:
        return '배고픔';
      case CatEmotion.sleepy:
        return '졸림';
      case CatEmotion.lonely:
        return '외로움';
      case CatEmotion.tired:
        return '피곤함';
    }
  }

  String get speech {
    switch (this) {
      case CatEmotion.happy:
        return '오늘 케어가 좋아서 기분이 반짝해요.';
      case CatEmotion.hungry:
        return '밥 시간이 가까워졌어요. 사료를 확인해 주세요.';
      case CatEmotion.sleepy:
        return '조용한 휴식 시간이 필요해 보여요.';
      case CatEmotion.lonely:
        return '가족의 놀이 시간이 기다려져요.';
      case CatEmotion.tired:
        return '약과 건강 기록을 한번 살펴봐 주세요.';
    }
  }

  IconData get icon {
    switch (this) {
      case CatEmotion.happy:
        return Icons.sentiment_very_satisfied_rounded;
      case CatEmotion.hungry:
        return Icons.restaurant_rounded;
      case CatEmotion.sleepy:
        return Icons.bedtime_rounded;
      case CatEmotion.lonely:
        return Icons.favorite_border_rounded;
      case CatEmotion.tired:
        return Icons.healing_rounded;
    }
  }

  Color color(ColorScheme scheme) {
    switch (this) {
      case CatEmotion.happy:
        return Colors.teal;
      case CatEmotion.hungry:
        return Colors.deepOrange;
      case CatEmotion.sleepy:
        return Colors.indigo;
      case CatEmotion.lonely:
        return Colors.pink;
      case CatEmotion.tired:
        return scheme.tertiary;
    }
  }
}

extension CareTypeLabel on CareType {
  String get label {
    switch (this) {
      case CareType.feeding:
        return '사료 급여';
      case CareType.water:
        return '물 교체';
      case CareType.litter:
        return '화장실 청소';
      case CareType.play:
        return '놀이 시간';
      case CareType.medicine:
        return '약 복용';
    }
  }

  String get shortLabel {
    switch (this) {
      case CareType.feeding:
        return '사료';
      case CareType.water:
        return '물';
      case CareType.litter:
        return '화장실';
      case CareType.play:
        return '놀이';
      case CareType.medicine:
        return '약';
    }
  }

  IconData get icon {
    switch (this) {
      case CareType.feeding:
        return Icons.restaurant_rounded;
      case CareType.water:
        return Icons.water_drop_rounded;
      case CareType.litter:
        return Icons.cleaning_services_rounded;
      case CareType.play:
        return Icons.sports_esports_rounded;
      case CareType.medicine:
        return Icons.medication_rounded;
    }
  }

  RecordType get recordType {
    switch (this) {
      case CareType.feeding:
        return RecordType.feeding;
      case CareType.water:
        return RecordType.water;
      case CareType.litter:
        return RecordType.litter;
      case CareType.play:
        return RecordType.behavior;
      case CareType.medicine:
        return RecordType.health;
    }
  }
}

extension RecordTypeLabel on RecordType {
  String get label {
    switch (this) {
      case RecordType.feeding:
        return '급식';
      case RecordType.water:
        return '물';
      case RecordType.litter:
        return '화장실';
      case RecordType.health:
        return '건강';
      case RecordType.behavior:
        return '행동';
      case RecordType.photo:
        return '사진 일기';
    }
  }

  IconData get icon {
    switch (this) {
      case RecordType.feeding:
        return Icons.restaurant_menu_rounded;
      case RecordType.water:
        return Icons.water_drop_outlined;
      case RecordType.litter:
        return Icons.cleaning_services_outlined;
      case RecordType.health:
        return Icons.monitor_heart_rounded;
      case RecordType.behavior:
        return Icons.pets_rounded;
      case RecordType.photo:
        return Icons.photo_camera_rounded;
    }
  }
}

extension RoleLabel on MemberRole {
  String get label {
    switch (this) {
      case MemberRole.primary:
        return '메인 보호자';
      case MemberRole.partner:
        return '공동 보호자';
    }
  }
}

class UserProfile {
  UserProfile({
    required this.name,
    required this.email,
    required this.photoColor,
  });

  String name;
  String email;
  Color photoColor;
}

class CatProfile {
  CatProfile({
    required this.name,
    required this.age,
    required this.sex,
    required this.breed,
    required this.weight,
    required this.photoColor,
  });

  String name;
  int age;
  String sex;
  String breed;
  double weight;
  Color photoColor;
}

class FamilyMember {
  FamilyMember({
    required this.name,
    required this.role,
    required this.participation,
    required this.color,
  });

  String name;
  MemberRole role;
  int participation;
  Color color;
}

class CareTask {
  CareTask({
    required this.type,
    required this.dueHour,
    required this.assignee,
    required this.reminder,
    this.done = false,
    this.completedBy,
    this.completedAt,
  });

  CareType type;
  int dueHour;
  String assignee;
  bool reminder;
  bool done;
  String? completedBy;
  DateTime? completedAt;
}

class Routine {
  Routine({
    required this.id,
    required this.type,
    required this.timeLabel,
    required this.assignee,
    required this.repeatLabel,
    required this.reminder,
  });

  int id;
  CareType type;
  String timeLabel;
  String assignee;
  String repeatLabel;
  bool reminder;
}

class RecordEntry {
  RecordEntry({
    required this.type,
    required this.title,
    required this.note,
    required this.actor,
    required this.createdAt,
    this.weight,
    this.hasPhoto = false,
  });

  RecordType type;
  String title;
  String note;
  String actor;
  DateTime createdAt;
  double? weight;
  bool hasPhoto;
}

class FamilyActivity {
  FamilyActivity({
    required this.title,
    required this.detail,
    required this.actor,
    required this.createdAt,
    required this.icon,
  });

  String title;
  String detail;
  String actor;
  DateTime createdAt;
  IconData icon;
}

class ChatMessage {
  ChatMessage({
    required this.sender,
    required this.message,
    required this.createdAt,
  });

  String sender;
  String message;
  DateTime createdAt;
}

class RiskItem {
  RiskItem({
    required this.title,
    required this.detail,
    required this.icon,
    required this.level,
  });

  String title;
  String detail;
  IconData icon;
  String level;
}

class WithPrototypeApp extends StatefulWidget {
  const WithPrototypeApp({super.key});

  @override
  State<WithPrototypeApp> createState() => _WithPrototypeAppState();
}

class _WithPrototypeAppState extends State<WithPrototypeApp> {
  bool _authenticated = false;
  bool _onboardingDone = false;
  bool _autoLogin = true;
  bool _darkMode = false;
  bool _deleted = false;
  CatEmotion _emotion = CatEmotion.hungry;
  CatProfile? _cat;
  DateTime _lastSyncedAt = DateTime.now();
  DateTime? _duplicateFeedAt;
  int _routineId = 4;

  final UserProfile _user = UserProfile(
    name: '다은',
    email: 'with@example.com',
    photoColor: const Color(0xFF2A9D8F),
  );

  final List<FamilyMember> _family = [
    FamilyMember(
      name: '다은',
      role: MemberRole.primary,
      participation: 46,
      color: const Color(0xFF2A9D8F),
    ),
    FamilyMember(
      name: '민준',
      role: MemberRole.partner,
      participation: 32,
      color: const Color(0xFFE76F51),
    ),
    FamilyMember(
      name: '서윤',
      role: MemberRole.partner,
      participation: 22,
      color: const Color(0xFF577590),
    ),
  ];

  final List<CareTask> _careTasks = [
    CareTask(
      type: CareType.feeding,
      dueHour: 8,
      assignee: '다은',
      reminder: true,
    ),
    CareTask(
      type: CareType.water,
      dueHour: 10,
      assignee: '민준',
      reminder: true,
    ),
    CareTask(
      type: CareType.litter,
      dueHour: 13,
      assignee: '서윤',
      reminder: true,
    ),
    CareTask(
      type: CareType.play,
      dueHour: 19,
      assignee: '다은',
      reminder: false,
    ),
    CareTask(
      type: CareType.medicine,
      dueHour: 21,
      assignee: '민준',
      reminder: true,
    ),
  ];

  final List<Routine> _routines = [
    Routine(
      id: 1,
      type: CareType.feeding,
      timeLabel: '08:00',
      assignee: '다은',
      repeatLabel: '매일',
      reminder: true,
    ),
    Routine(
      id: 2,
      type: CareType.water,
      timeLabel: '10:00',
      assignee: '민준',
      repeatLabel: '매일',
      reminder: true,
    ),
    Routine(
      id: 3,
      type: CareType.litter,
      timeLabel: '13:00',
      assignee: '서윤',
      repeatLabel: '월, 수, 금',
      reminder: true,
    ),
  ];

  final List<RecordEntry> _records = [
    RecordEntry(
      type: RecordType.health,
      title: '체중 측정',
      note: '컨디션 양호, 4.8kg 유지',
      actor: '다은',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      weight: 4.8,
    ),
    RecordEntry(
      type: RecordType.photo,
      title: '창가 낮잠',
      note: '햇빛 드는 자리에서 오래 쉬었어요.',
      actor: '서윤',
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      hasPhoto: true,
    ),
    RecordEntry(
      type: RecordType.feeding,
      title: '아침 급식 완료',
      note: '건식 45g',
      actor: '민준',
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
    ),
  ];

  final List<FamilyActivity> _activities = [
    FamilyActivity(
      title: '아침 급식 완료',
      detail: '건식 45g 기록',
      actor: '민준',
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
      icon: Icons.restaurant_rounded,
    ),
    FamilyActivity(
      title: '사진 일기 추가',
      detail: '창가 낮잠 사진',
      actor: '서윤',
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      icon: Icons.photo_camera_rounded,
    ),
  ];

  final List<ChatMessage> _chat = [
    ChatMessage(
      sender: '민준',
      message: '저녁 약은 제가 챙길게요.',
      createdAt: DateTime.now().subtract(const Duration(minutes: 38)),
    ),
    ChatMessage(
      sender: '서윤',
      message: '화장실 모래가 조금 줄었어요.',
      createdAt: DateTime.now().subtract(const Duration(minutes: 20)),
    ),
  ];

  final Map<String, bool> _notificationSettings = {
    '급식 알림': true,
    '물 교체 알림': true,
    '청소 알림': true,
    '약 알림': true,
    '재알림': true,
    '감정 알림': true,
    '긴급 알림': true,
  };

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WITH',
      debugShowCheckedModeBanner: false,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      themeMode: _darkMode ? ThemeMode.dark : ThemeMode.light,
      home: _buildHome(),
    );
  }

  ThemeData _theme(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF2A9D8F),
      brightness: brightness,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: brightness == Brightness.light
          ? const Color(0xFFF7F8F6)
          : const Color(0xFF101414),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget _buildHome() {
    if (!_authenticated) {
      return AuthScreen(
        autoLogin: _autoLogin,
        deleted: _deleted,
        onAutoLoginChanged: (value) => setState(() => _autoLogin = value),
        onAuthenticated: () {
          setState(() {
            _authenticated = true;
            _deleted = false;
          });
        },
        onResetPassword: _showResetPassword,
      );
    }

    if (!_onboardingDone) {
      return OnboardingScreen(
        onDone: () => setState(() => _onboardingDone = true),
      );
    }

    if (_cat == null) {
      return CatSetupScreen(
        title: '고양이 등록',
        actionLabel: 'WITH 시작하기',
        onSave: (cat) {
          setState(() {
            _cat = cat;
            _activities.insert(
              0,
              FamilyActivity(
                title: '${cat.name} 프로필 등록',
                detail: '${cat.breed}, ${cat.weight.toStringAsFixed(1)}kg',
                actor: _user.name,
                createdAt: DateTime.now(),
                icon: Icons.pets_rounded,
              ),
            );
          });
        },
      );
    }

    return AppShell(
      user: _user,
      cat: _cat!,
      family: _family,
      tasks: _careTasks,
      routines: _routines,
      records: _records,
      activities: _activities,
      chat: _chat,
      emotion: _emotion,
      lastSyncedAt: _lastSyncedAt,
      risks: _buildRisks(),
      notificationSettings: _notificationSettings,
      darkMode: _darkMode,
      onEmotionChanged: (emotion) => setState(() => _emotion = emotion),
      onTaskUpdated: _updateCareTask,
      onRoutineSaved: _saveRoutine,
      onRoutineDeleted: _deleteRoutine,
      onRecordAdded: _addRecord,
      onFamilyMemberRoleChanged: _changeRole,
      onInviteFamily: _inviteFamily,
      onSendChat: _sendChat,
      onCatSaved: _saveCat,
      onUserSaved: _saveUser,
      onNotificationChanged: (key, value) {
        setState(() => _notificationSettings[key] = value);
      },
      onDarkModeChanged: (value) => setState(() => _darkMode = value),
      onLogout: () {
        setState(() {
          _authenticated = false;
          _onboardingDone = _autoLogin;
        });
      },
      onDeleteAccount: () {
        setState(() {
          _authenticated = false;
          _onboardingDone = false;
          _cat = null;
          _deleted = true;
        });
      },
    );
  }

  void _showResetPassword() {
    final messenger = ScaffoldMessenger.maybeOf(context);
    messenger?.showSnackBar(
      const SnackBar(content: Text('비밀번호 재설정 링크를 이메일로 보냈습니다.')),
    );
  }

  List<RiskItem> _buildRisks() {
    final now = DateTime.now();
    final risks = <RiskItem>[];
    for (final task in _careTasks) {
      if (task.done || now.hour < task.dueHour) {
        continue;
      }
      if (task.type == CareType.feeding) {
        risks.add(
          RiskItem(
            title: '급식 누락 감지',
            detail: '${task.dueHour}:00 예정 사료 급여가 아직 완료되지 않았어요.',
            icon: Icons.warning_amber_rounded,
            level: '주의',
          ),
        );
      }
      if (task.type == CareType.water) {
        risks.add(
          RiskItem(
            title: '물 부족 가능성',
            detail: '오늘 물 교체 기록이 없어 신선도를 확인해야 해요.',
            icon: Icons.water_drop_rounded,
            level: '주의',
          ),
        );
      }
      if (task.type == CareType.litter) {
        risks.add(
          RiskItem(
            title: '청소 누락 감지',
            detail: '화장실 청소 루틴이 지연되고 있어요.',
            icon: Icons.cleaning_services_rounded,
            level: '확인',
          ),
        );
      }
    }
    if (_duplicateFeedAt != null &&
        now.difference(_duplicateFeedAt!).inHours < 12) {
      risks.add(
        RiskItem(
          title: '중복 급여 감지',
          detail: '사료 급여가 짧은 간격으로 두 번 기록되었어요.',
          icon: Icons.error_outline_rounded,
          level: '긴급',
        ),
      );
    }
    return risks;
  }

  void _updateCareTask(CareType type, bool done) {
    setState(() {
      final task = _careTasks.firstWhere((item) => item.type == type);
      if (type == CareType.feeding && done && task.done) {
        _duplicateFeedAt = DateTime.now();
        _activities.insert(
          0,
          FamilyActivity(
            title: '중복 급여 가능성 감지',
            detail: '이미 완료된 사료 급여가 다시 기록되었습니다.',
            actor: 'WITH',
            createdAt: DateTime.now(),
            icon: Icons.error_outline_rounded,
          ),
        );
        _lastSyncedAt = DateTime.now();
        _emotion = CatEmotion.tired;
        return;
      }

      task.done = done;
      task.completedBy = done ? _user.name : null;
      task.completedAt = done ? DateTime.now() : null;
      _lastSyncedAt = DateTime.now();

      if (done) {
        _records.insert(
          0,
          RecordEntry(
            type: type.recordType,
            title: '${type.label} 완료',
            note: '${task.assignee} 담당 루틴을 ${_user.name}님이 체크했어요.',
            actor: _user.name,
            createdAt: DateTime.now(),
          ),
        );
        _activities.insert(
          0,
          FamilyActivity(
            title: '${type.label} 완료',
            detail: '${_user.name}님이 빠른 체크로 완료',
            actor: _user.name,
            createdAt: DateTime.now(),
            icon: type.icon,
          ),
        );
      }

      _emotion = _inferEmotion();
    });
  }

  CatEmotion _inferEmotion() {
    final allDone = _careTasks.every((task) => task.done);
    if (allDone) {
      return CatEmotion.happy;
    }
    if (!_careTasks.firstWhere((task) => task.type == CareType.feeding).done) {
      return CatEmotion.hungry;
    }
    if (!_careTasks.firstWhere((task) => task.type == CareType.play).done) {
      return CatEmotion.lonely;
    }
    if (!_careTasks.firstWhere((task) => task.type == CareType.medicine).done) {
      return CatEmotion.tired;
    }
    return CatEmotion.sleepy;
  }

  void _saveRoutine(Routine routine) {
    setState(() {
      final index = _routines.indexWhere((item) => item.id == routine.id);
      if (index >= 0) {
        _routines[index] = routine;
      } else {
        routine.id = _routineId++;
        _routines.insert(0, routine);
      }
      _activities.insert(
        0,
        FamilyActivity(
          title: '루틴 스케줄 업데이트',
          detail: '${routine.type.label} ${routine.timeLabel} ${routine.repeatLabel}',
          actor: _user.name,
          createdAt: DateTime.now(),
          icon: Icons.calendar_month_rounded,
        ),
      );
      _lastSyncedAt = DateTime.now();
    });
  }

  void _deleteRoutine(Routine routine) {
    setState(() {
      _routines.removeWhere((item) => item.id == routine.id);
      _activities.insert(
        0,
        FamilyActivity(
          title: '루틴 삭제',
          detail: '${routine.type.label} 일정이 삭제되었습니다.',
          actor: _user.name,
          createdAt: DateTime.now(),
          icon: Icons.delete_outline_rounded,
        ),
      );
      _lastSyncedAt = DateTime.now();
    });
  }

  void _addRecord(RecordEntry record) {
    setState(() {
      _records.insert(0, record);
      if (record.weight != null && _cat != null) {
        _cat!.weight = record.weight!;
      }
      _activities.insert(
        0,
        FamilyActivity(
          title: '${record.type.label} 기록 추가',
          detail: record.title,
          actor: record.actor,
          createdAt: DateTime.now(),
          icon: record.type.icon,
        ),
      );
      _lastSyncedAt = DateTime.now();
    });
  }

  void _changeRole(FamilyMember member, MemberRole role) {
    setState(() {
      member.role = role;
      _activities.insert(
        0,
        FamilyActivity(
          title: '역할 설정 변경',
          detail: '${member.name}님이 ${role.label}(으)로 변경되었습니다.',
          actor: _user.name,
          createdAt: DateTime.now(),
          icon: Icons.manage_accounts_rounded,
        ),
      );
      _lastSyncedAt = DateTime.now();
    });
  }

  void _inviteFamily(String name) {
    setState(() {
      _family.add(
        FamilyMember(
          name: name,
          role: MemberRole.partner,
          participation: 0,
          color: Colors.primaries[_family.length % Colors.primaries.length],
        ),
      );
      _activities.insert(
        0,
        FamilyActivity(
          title: '가족 초대',
          detail: '$name님에게 초대 링크가 공유되었습니다.',
          actor: _user.name,
          createdAt: DateTime.now(),
          icon: Icons.link_rounded,
        ),
      );
      _lastSyncedAt = DateTime.now();
    });
  }

  void _sendChat(String message) {
    setState(() {
      _chat.insert(
        0,
        ChatMessage(
          sender: _user.name,
          message: message,
          createdAt: DateTime.now(),
        ),
      );
      _lastSyncedAt = DateTime.now();
    });
  }

  void _saveCat(CatProfile cat) {
    setState(() {
      _cat = cat;
      _activities.insert(
        0,
        FamilyActivity(
          title: '고양이 정보 수정',
          detail: '${cat.name}, ${cat.weight.toStringAsFixed(1)}kg',
          actor: _user.name,
          createdAt: DateTime.now(),
          icon: Icons.pets_rounded,
        ),
      );
      _lastSyncedAt = DateTime.now();
    });
  }

  void _saveUser(UserProfile user) {
    setState(() {
      _user.name = user.name;
      _user.email = user.email;
      _user.photoColor = user.photoColor;
      _lastSyncedAt = DateTime.now();
    });
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({
    super.key,
    required this.autoLogin,
    required this.deleted,
    required this.onAutoLoginChanged,
    required this.onAuthenticated,
    required this.onResetPassword,
  });

  final bool autoLogin;
  final bool deleted;
  final ValueChanged<bool> onAutoLoginChanged;
  final VoidCallback onAuthenticated;
  final VoidCallback onResetPassword;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _loginMode = true;
  final TextEditingController _emailController =
      TextEditingController(text: 'with@example.com');
  final TextEditingController _passwordController =
      TextEditingController(text: 'with1234');
  final TextEditingController _nameController =
      TextEditingController(text: '다은');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.pets_rounded,
                          color: scheme.onPrimaryContainer,
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'WITH',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            Text(
                              '가족이 함께 돌보는 고양이 케어',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  if (widget.deleted)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: InfoBanner(
                        icon: Icons.info_outline_rounded,
                        title: '회원 탈퇴가 완료되었습니다',
                        detail: '프로토타입 상태가 초기화되었습니다.',
                      ),
                    ),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SegmentedButton<bool>(
                            segments: const [
                              ButtonSegment(
                                value: true,
                                icon: Icon(Icons.login_rounded),
                                label: Text('로그인'),
                              ),
                              ButtonSegment(
                                value: false,
                                icon: Icon(Icons.person_add_alt_rounded),
                                label: Text('회원가입'),
                              ),
                            ],
                            selected: {_loginMode},
                            onSelectionChanged: (value) {
                              setState(() => _loginMode = value.first);
                            },
                          ),
                          const SizedBox(height: 18),
                          if (!_loginMode) ...[
                            TextField(
                              controller: _nameController,
                              decoration: const InputDecoration(
                                labelText: '이름',
                                prefixIcon: Icon(Icons.badge_rounded),
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],
                          TextField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                              labelText: '이메일',
                              prefixIcon: Icon(Icons.mail_outline_rounded),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _passwordController,
                            obscureText: true,
                            decoration: const InputDecoration(
                              labelText: '비밀번호',
                              prefixIcon: Icon(Icons.lock_outline_rounded),
                            ),
                          ),
                          const SizedBox(height: 8),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('자동 로그인'),
                            secondary: const Icon(Icons.verified_user_rounded),
                            value: widget.autoLogin,
                            onChanged: widget.onAutoLoginChanged,
                          ),
                          const SizedBox(height: 12),
                          FilledButton.icon(
                            onPressed: widget.onAuthenticated,
                            icon: Icon(
                              _loginMode
                                  ? Icons.login_rounded
                                  : Icons.person_add_alt_rounded,
                            ),
                            label: Text(_loginMode ? '로그인' : '가입하고 시작'),
                          ),
                          TextButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('비밀번호 재설정 링크를 이메일로 보냈습니다.'),
                                ),
                              );
                              widget.onResetPassword();
                            },
                            icon: const Icon(Icons.key_rounded),
                            label: const Text('비밀번호 재설정'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;
  bool _notification = true;
  bool _camera = true;
  bool _photo = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _OnboardingPage(
        icon: Icons.favorite_rounded,
        title: '혼자 놓치지 않는 케어',
        body: '가족이 사료, 물, 화장실, 놀이, 약 루틴을 함께 체크합니다.',
      ),
      _OnboardingPage(
        icon: Icons.sync_rounded,
        title: '실시간으로 공유되는 상태',
        body: '빠른 완료 체크와 활동 피드로 누가 무엇을 했는지 바로 확인합니다.',
      ),
      _permissionPage(),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (value) => setState(() => _page = value),
                children: pages,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      pages.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: _page == index ? 28 : 8,
                        height: 8,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          color: _page == index
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.outlineVariant,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: widget.onDone,
                          child: const Text('건너뛰기'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () {
                            if (_page == pages.length - 1) {
                              widget.onDone();
                            } else {
                              _controller.nextPage(
                                duration: const Duration(milliseconds: 240),
                                curve: Curves.easeOut,
                              );
                            }
                          },
                          icon: Icon(
                            _page == pages.length - 1
                                ? Icons.check_rounded
                                : Icons.arrow_forward_rounded,
                          ),
                          label: Text(_page == pages.length - 1 ? '완료' : '다음'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _permissionPage() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.admin_panel_settings_rounded,
                size: 72,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 24),
              Text(
                '필요한 권한을 확인해요',
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text(
                '프로토타입에서는 실제 권한 요청 대신 설정 흐름을 보여줍니다.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              Card(
                child: Column(
                  children: [
                    CheckboxListTile(
                      value: _notification,
                      onChanged: (value) =>
                          setState(() => _notification = value ?? true),
                      title: const Text('알림 권한'),
                      secondary: const Icon(Icons.notifications_rounded),
                    ),
                    const Divider(height: 1),
                    CheckboxListTile(
                      value: _camera,
                      onChanged: (value) =>
                          setState(() => _camera = value ?? true),
                      title: const Text('카메라 권한'),
                      secondary: const Icon(Icons.photo_camera_rounded),
                    ),
                    const Divider(height: 1),
                    CheckboxListTile(
                      value: _photo,
                      onChanged: (value) =>
                          setState(() => _photo = value ?? true),
                      title: const Text('사진 접근 권한'),
                      secondary: const Icon(Icons.photo_library_rounded),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 136,
                height: 136,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                  size: 72,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              Text(
                body,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CatSetupScreen extends StatefulWidget {
  const CatSetupScreen({
    super.key,
    required this.title,
    required this.actionLabel,
    required this.onSave,
    this.initialCat,
  });

  final String title;
  final String actionLabel;
  final ValueChanged<CatProfile> onSave;
  final CatProfile? initialCat;

  @override
  State<CatSetupScreen> createState() => _CatSetupScreenState();
}

class _CatSetupScreenState extends State<CatSetupScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _ageController;
  late final TextEditingController _breedController;
  late final TextEditingController _weightController;
  late String _sex;
  late Color _photoColor;

  @override
  void initState() {
    super.initState();
    final cat = widget.initialCat;
    _nameController = TextEditingController(text: cat?.name ?? '모모');
    _ageController = TextEditingController(text: '${cat?.age ?? 3}');
    _breedController = TextEditingController(text: cat?.breed ?? '코리안 숏헤어');
    _weightController =
        TextEditingController(text: (cat?.weight ?? 4.8).toStringAsFixed(1));
    _sex = cat?.sex ?? '여아';
    _photoColor = cat?.photoColor ?? const Color(0xFFE9C46A);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _breedController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final content = Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    widget.title,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '가족이 함께 볼 고양이 프로필을 만들어 주세요.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Column(
                      children: [
                        CatAvatar(color: _photoColor, size: 112),
                        const SizedBox(height: 12),
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          children: [
                            _ColorPickButton(
                              color: const Color(0xFFE9C46A),
                              selected: _photoColor == const Color(0xFFE9C46A),
                              onTap: () => setState(
                                () => _photoColor = const Color(0xFFE9C46A),
                              ),
                            ),
                            _ColorPickButton(
                              color: const Color(0xFFF4A261),
                              selected: _photoColor == const Color(0xFFF4A261),
                              onTap: () => setState(
                                () => _photoColor = const Color(0xFFF4A261),
                              ),
                            ),
                            _ColorPickButton(
                              color: const Color(0xFF90BE6D),
                              selected: _photoColor == const Color(0xFF90BE6D),
                              onTap: () => setState(
                                () => _photoColor = const Color(0xFF90BE6D),
                              ),
                            ),
                            _ColorPickButton(
                              color: const Color(0xFF577590),
                              selected: _photoColor == const Color(0xFF577590),
                              onTap: () => setState(
                                () => _photoColor = const Color(0xFF577590),
                              ),
                            ),
                          ],
                        ),
                        TextButton.icon(
                          onPressed: () {
                            const palette = [
                              Color(0xFFE9C46A),
                              Color(0xFFF4A261),
                              Color(0xFF90BE6D),
                              Color(0xFF577590),
                            ];
                            final nextIndex =
                                (palette.indexOf(_photoColor) + 1) % palette.length;
                            setState(() => _photoColor = palette[nextIndex]);
                          },
                          icon: const Icon(Icons.photo_camera_rounded),
                          label: const Text('프로필 사진 등록'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: '이름',
                      prefixIcon: Icon(Icons.pets_rounded),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _ageController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: '나이',
                            prefixIcon: Icon(Icons.cake_rounded),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _sex,
                          decoration: const InputDecoration(
                            labelText: '성별',
                            prefixIcon: Icon(Icons.wc_rounded),
                          ),
                          items: const [
                            DropdownMenuItem(value: '여아', child: Text('여아')),
                            DropdownMenuItem(value: '남아', child: Text('남아')),
                            DropdownMenuItem(value: '중성화 여아', child: Text('중성화 여아')),
                            DropdownMenuItem(value: '중성화 남아', child: Text('중성화 남아')),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _sex = value);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _breedController,
                    decoration: const InputDecoration(
                      labelText: '품종',
                      prefixIcon: Icon(Icons.category_rounded),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _weightController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: '몸무게 kg',
                      prefixIcon: Icon(Icons.monitor_weight_rounded),
                    ),
                  ),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: _save,
                    icon: const Icon(Icons.check_rounded),
                    label: Text(widget.actionLabel),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (widget.initialCat != null) {
      return content;
    }

    return Scaffold(body: SafeArea(child: content));
  }

  void _save() {
    widget.onSave(
      CatProfile(
        name: _nameController.text.trim().isEmpty
            ? '모모'
            : _nameController.text.trim(),
        age: int.tryParse(_ageController.text.trim()) ?? 3,
        sex: _sex,
        breed: _breedController.text.trim().isEmpty
            ? '코리안 숏헤어'
            : _breedController.text.trim(),
        weight: double.tryParse(_weightController.text.trim()) ?? 4.8,
        photoColor: _photoColor,
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.user,
    required this.cat,
    required this.family,
    required this.tasks,
    required this.routines,
    required this.records,
    required this.activities,
    required this.chat,
    required this.emotion,
    required this.lastSyncedAt,
    required this.risks,
    required this.notificationSettings,
    required this.darkMode,
    required this.onEmotionChanged,
    required this.onTaskUpdated,
    required this.onRoutineSaved,
    required this.onRoutineDeleted,
    required this.onRecordAdded,
    required this.onFamilyMemberRoleChanged,
    required this.onInviteFamily,
    required this.onSendChat,
    required this.onCatSaved,
    required this.onUserSaved,
    required this.onNotificationChanged,
    required this.onDarkModeChanged,
    required this.onLogout,
    required this.onDeleteAccount,
  });

  final UserProfile user;
  final CatProfile cat;
  final List<FamilyMember> family;
  final List<CareTask> tasks;
  final List<Routine> routines;
  final List<RecordEntry> records;
  final List<FamilyActivity> activities;
  final List<ChatMessage> chat;
  final CatEmotion emotion;
  final DateTime lastSyncedAt;
  final List<RiskItem> risks;
  final Map<String, bool> notificationSettings;
  final bool darkMode;
  final ValueChanged<CatEmotion> onEmotionChanged;
  final void Function(CareType type, bool done) onTaskUpdated;
  final ValueChanged<Routine> onRoutineSaved;
  final ValueChanged<Routine> onRoutineDeleted;
  final ValueChanged<RecordEntry> onRecordAdded;
  final void Function(FamilyMember member, MemberRole role)
      onFamilyMemberRoleChanged;
  final ValueChanged<String> onInviteFamily;
  final ValueChanged<String> onSendChat;
  final ValueChanged<CatProfile> onCatSaved;
  final ValueChanged<UserProfile> onUserSaved;
  final void Function(String key, bool value) onNotificationChanged;
  final ValueChanged<bool> onDarkModeChanged;
  final VoidCallback onLogout;
  final VoidCallback onDeleteAccount;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = _destinations;
    final pages = [
      HomeScreen(
        user: widget.user,
        cat: widget.cat,
        tasks: widget.tasks,
        activities: widget.activities,
        emotion: widget.emotion,
        risks: widget.risks,
        lastSyncedAt: widget.lastSyncedAt,
        onEmotionChanged: widget.onEmotionChanged,
        onTaskUpdated: widget.onTaskUpdated,
      ),
      CareScreen(
        tasks: widget.tasks,
        risks: widget.risks,
        onTaskUpdated: widget.onTaskUpdated,
      ),
      ScheduleScreen(
        family: widget.family,
        routines: widget.routines,
        onRoutineSaved: widget.onRoutineSaved,
        onRoutineDeleted: widget.onRoutineDeleted,
      ),
      RecordsScreen(
        records: widget.records,
        user: widget.user,
        onRecordAdded: widget.onRecordAdded,
      ),
      FamilyScreen(
        family: widget.family,
        activities: widget.activities,
        chat: widget.chat,
        onRoleChanged: widget.onFamilyMemberRoleChanged,
        onInviteFamily: widget.onInviteFamily,
        onSendChat: widget.onSendChat,
      ),
      StatsScreen(
        tasks: widget.tasks,
        records: widget.records,
        family: widget.family,
      ),
      MyPageScreen(
        user: widget.user,
        cat: widget.cat,
        notificationSettings: widget.notificationSettings,
        darkMode: widget.darkMode,
        onCatSaved: widget.onCatSaved,
        onUserSaved: widget.onUserSaved,
        onNotificationChanged: widget.onNotificationChanged,
        onDarkModeChanged: widget.onDarkModeChanged,
        onLogout: widget.onLogout,
        onDeleteAccount: widget.onDeleteAccount,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 920;
        if (wide) {
          return Scaffold(
            body: SafeArea(
              child: Row(
                children: [
                  NavigationRail(
                    selectedIndex: _index,
                    onDestinationSelected: (value) =>
                        setState(() => _index = value),
                    labelType: NavigationRailLabelType.all,
                    leading: Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: CatAvatar(color: widget.cat.photoColor, size: 56),
                    ),
                    destinations: destinations
                        .map(
                          (item) => NavigationRailDestination(
                            icon: Icon(item.icon),
                            selectedIcon: Icon(item.selectedIcon),
                            label: Text(item.label),
                          ),
                        )
                        .toList(),
                  ),
                  const VerticalDivider(width: 1),
                  Expanded(child: pages[_index]),
                ],
              ),
            ),
          );
        }

        return Scaffold(
          body: SafeArea(child: pages[_index]),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (value) => setState(() => _index = value),
            destinations: destinations
                .map(
                  (item) => NavigationDestination(
                    icon: Icon(item.icon),
                    selectedIcon: Icon(item.selectedIcon),
                    label: item.label,
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }

  List<_DestinationItem> get _destinations => [
        _DestinationItem('홈', Icons.home_outlined, Icons.home_rounded),
        _DestinationItem(
          '케어',
          Icons.check_circle_outline_rounded,
          Icons.check_circle_rounded,
        ),
        _DestinationItem(
          '스케줄',
          Icons.calendar_month_outlined,
          Icons.calendar_month_rounded,
        ),
        _DestinationItem(
          '기록',
          Icons.edit_note_outlined,
          Icons.edit_note_rounded,
        ),
        _DestinationItem(
          '가족',
          Icons.groups_outlined,
          Icons.groups_rounded,
        ),
        _DestinationItem(
          '통계',
          Icons.bar_chart_outlined,
          Icons.bar_chart_rounded,
        ),
        _DestinationItem(
          'MY',
          Icons.person_outline_rounded,
          Icons.person_rounded,
        ),
      ];
}

class _DestinationItem {
  _DestinationItem(this.label, this.icon, this.selectedIcon);

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.user,
    required this.cat,
    required this.tasks,
    required this.activities,
    required this.emotion,
    required this.risks,
    required this.lastSyncedAt,
    required this.onEmotionChanged,
    required this.onTaskUpdated,
  });

  final UserProfile user;
  final CatProfile cat;
  final List<CareTask> tasks;
  final List<FamilyActivity> activities;
  final CatEmotion emotion;
  final List<RiskItem> risks;
  final DateTime lastSyncedAt;
  final ValueChanged<CatEmotion> onEmotionChanged;
  final void Function(CareType type, bool done) onTaskUpdated;

  @override
  Widget build(BuildContext context) {
    final completed = tasks.where((task) => task.done).length;
    final progress = completed / tasks.length;
    return ScreenScaffold(
      title: '오늘의 WITH',
      subtitle: '${cat.name}의 케어 상태를 가족과 함께 확인해요.',
      actions: [
        SyncChip(lastSyncedAt: lastSyncedAt),
      ],
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 760;
              final emotionCard = EmotionPanel(
                cat: cat,
                emotion: emotion,
                onEmotionChanged: onEmotionChanged,
              );
              final careCard = TodayCarePanel(
                tasks: tasks,
                progress: progress,
                completed: completed,
                onTaskUpdated: onTaskUpdated,
              );
              if (wide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 5, child: emotionCard),
                    const SizedBox(width: 14),
                    Expanded(flex: 4, child: careCard),
                  ],
                );
              }
              return Column(
                children: [
                  emotionCard,
                  const SizedBox(height: 14),
                  careCard,
                ],
              );
            },
          ),
          const SizedBox(height: 14),
          RiskPanel(risks: risks),
          const SizedBox(height: 14),
          SectionHeader(
            title: '가족 활동',
            trailing: Text('${activities.length}개'),
          ),
          const SizedBox(height: 8),
          ...activities.take(5).map(ActivityTile.new),
        ],
      ),
    );
  }
}

class EmotionPanel extends StatelessWidget {
  const EmotionPanel({
    super.key,
    required this.cat,
    required this.emotion,
    required this.onEmotionChanged,
  });

  final CatProfile cat;
  final CatEmotion emotion;
  final ValueChanged<CatEmotion> onEmotionChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final emotionColor = emotion.color(scheme);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${cat.name}의 감정',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                Chip(
                  avatar: Icon(emotion.icon, size: 18),
                  label: Text(emotion.label),
                  backgroundColor: emotionColor.withOpacity(0.12),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Center(
              child: TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 900),
                tween: Tween(begin: 0.94, end: 1),
                curve: Curves.elasticOut,
                builder: (context, scale, child) {
                  return Transform.scale(scale: scale, child: child);
                },
                child: Column(
                  children: [
                    CatCharacter(
                      color: cat.photoColor,
                      emotion: emotion,
                      size: 168,
                    ),
                    const SizedBox(height: 14),
                    Container(
                      constraints: const BoxConstraints(maxWidth: 360),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.chat_bubble_outline_rounded,
                              color: emotionColor),
                          const SizedBox(width: 10),
                          Expanded(child: Text(emotion.speech)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: CatEmotion.values
                  .map(
                    (item) => ChoiceChip(
                      avatar: Icon(item.icon, size: 18),
                      label: Text(item.label),
                      selected: item == emotion,
                      onSelected: (_) => onEmotionChanged(item),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class TodayCarePanel extends StatelessWidget {
  const TodayCarePanel({
    super.key,
    required this.tasks,
    required this.progress,
    required this.completed,
    required this.onTaskUpdated,
  });

  final List<CareTask> tasks;
  final double progress;
  final int completed;
  final void Function(CareType type, bool done) onTaskUpdated;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: '오늘의 케어',
              trailing: Text('$completed/${tasks.length} 완료'),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                minHeight: 12,
                value: progress,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tasks
                  .map(
                    (task) => FilterChip(
                      avatar: Icon(task.type.icon, size: 18),
                      label: Text(task.type.shortLabel),
                      selected: task.done,
                      onSelected: (value) =>
                          onTaskUpdated(task.type, value || task.done),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 12),
            Text(
              '이미 완료된 사료를 다시 체크하면 중복 급여 위험으로 표시됩니다.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class CareScreen extends StatelessWidget {
  const CareScreen({
    super.key,
    required this.tasks,
    required this.risks,
    required this.onTaskUpdated,
  });

  final List<CareTask> tasks;
  final List<RiskItem> risks;
  final void Function(CareType type, bool done) onTaskUpdated;

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      title: '케어 관리',
      subtitle: '사료, 물, 화장실, 놀이, 약 루틴을 빠르게 체크합니다.',
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          RiskPanel(risks: risks),
          const SizedBox(height: 14),
          ...tasks.map(
            (task) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: CareTaskTile(task: task, onTaskUpdated: onTaskUpdated),
            ),
          ),
        ],
      ),
    );
  }
}

class CareTaskTile extends StatelessWidget {
  const CareTaskTile({
    super.key,
    required this.task,
    required this.onTaskUpdated,
  });

  final CareTask task;
  final void Function(CareType type, bool done) onTaskUpdated;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: task.done
                  ? scheme.primaryContainer
                  : scheme.surfaceContainerHighest,
              child: Icon(
                task.type.icon,
                color: task.done
                    ? scheme.onPrimaryContainer
                    : scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.type.label,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${task.dueHour.toString().padLeft(2, '0')}:00 담당 ${task.assignee}'
                    '${task.completedBy == null ? '' : ' · ${task.completedBy} 완료'}',
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Switch(
                  value: task.done,
                  onChanged: (value) => onTaskUpdated(task.type, value),
                ),
                if (task.type == CareType.feeding)
                  TextButton(
                    onPressed: () => onTaskUpdated(task.type, true),
                    child: const Text('다시 기록'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({
    super.key,
    required this.family,
    required this.routines,
    required this.onRoutineSaved,
    required this.onRoutineDeleted,
  });

  final List<FamilyMember> family;
  final List<Routine> routines;
  final ValueChanged<Routine> onRoutineSaved;
  final ValueChanged<Routine> onRoutineDeleted;

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      title: '루틴 스케줄',
      subtitle: '반복 일정, 담당자, 리마인더를 관리합니다.',
      actions: [
        FilledButton.icon(
          onPressed: () => _openRoutineEditor(context),
          icon: const Icon(Icons.add_rounded),
          label: const Text('루틴 추가'),
        ),
      ],
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          _WeekCalendar(),
          const SizedBox(height: 14),
          ...routines.map(
            (routine) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: RoutineTile(
                routine: routine,
                onEdit: () => _openRoutineEditor(context, routine: routine),
                onDelete: () => onRoutineDeleted(routine),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openRoutineEditor(BuildContext context, {Routine? routine}) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => RoutineEditorSheet(
        family: family,
        routine: routine,
        onSave: (saved) {
          Navigator.of(context).pop();
          onRoutineSaved(saved);
        },
      ),
    );
  }
}

class _WeekCalendar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final start = now.subtract(Duration(days: now.weekday - 1));
    final days = List.generate(7, (index) => start.add(Duration(days: index)));
    const labels = ['월', '화', '수', '목', '금', '토', '일'];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: List.generate(days.length, (index) {
            final day = days[index];
            final selected = day.day == now.day &&
                day.month == now.month &&
                day.year == now.year;
            return Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 3),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: selected
                      ? Theme.of(context).colorScheme.primaryContainer
                      : Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
                child: Column(
                  children: [
                    Text(labels[index]),
                    const SizedBox(height: 6),
                    Text(
                      '${day.day}',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class RoutineTile extends StatelessWidget {
  const RoutineTile({
    super.key,
    required this.routine,
    required this.onEdit,
    required this.onDelete,
  });

  final Routine routine;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Icon(routine.type.icon)),
        title: Text(routine.type.label),
        subtitle: Text(
          '${routine.timeLabel} · ${routine.repeatLabel} · 담당 ${routine.assignee}',
        ),
        trailing: Wrap(
          spacing: 2,
          children: [
            IconButton(
              tooltip: '리마인더',
              onPressed: null,
              icon: Icon(
                routine.reminder
                    ? Icons.notifications_active_rounded
                    : Icons.notifications_off_rounded,
              ),
            ),
            IconButton(
              tooltip: '일정 수정',
              onPressed: onEdit,
              icon: const Icon(Icons.edit_rounded),
            ),
            IconButton(
              tooltip: '일정 삭제',
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline_rounded),
            ),
          ],
        ),
      ),
    );
  }
}

class RoutineEditorSheet extends StatefulWidget {
  const RoutineEditorSheet({
    super.key,
    required this.family,
    required this.onSave,
    this.routine,
  });

  final List<FamilyMember> family;
  final Routine? routine;
  final ValueChanged<Routine> onSave;

  @override
  State<RoutineEditorSheet> createState() => _RoutineEditorSheetState();
}

class _RoutineEditorSheetState extends State<RoutineEditorSheet> {
  late CareType _type;
  late TextEditingController _timeController;
  late String _assignee;
  late String _repeat;
  late bool _reminder;

  @override
  void initState() {
    super.initState();
    final routine = widget.routine;
    _type = routine?.type ?? CareType.feeding;
    _timeController =
        TextEditingController(text: routine?.timeLabel ?? '08:00');
    _assignee = routine?.assignee ?? widget.family.first.name;
    _repeat = routine?.repeatLabel ?? '매일';
    _reminder = routine?.reminder ?? true;
  }

  @override
  void dispose() {
    _timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 18,
          right: 18,
          top: 18,
          bottom: MediaQuery.of(context).viewInsets.bottom + 18,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.routine == null ? '루틴 생성' : '일정 수정',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<CareType>(
                value: _type,
                decoration: const InputDecoration(
                  labelText: '케어 항목',
                  prefixIcon: Icon(Icons.check_circle_outline_rounded),
                ),
                items: CareType.values
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(type.label),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _type = value);
                  }
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _timeController,
                decoration: const InputDecoration(
                  labelText: '시간',
                  hintText: '08:00',
                  prefixIcon: Icon(Icons.schedule_rounded),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _assignee,
                decoration: const InputDecoration(
                  labelText: '담당자',
                  prefixIcon: Icon(Icons.person_rounded),
                ),
                items: widget.family
                    .map(
                      (member) => DropdownMenuItem(
                        value: member.name,
                        child: Text(member.name),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _assignee = value);
                  }
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _repeat,
                decoration: const InputDecoration(
                  labelText: '반복 일정',
                  prefixIcon: Icon(Icons.repeat_rounded),
                ),
                items: const [
                  DropdownMenuItem(value: '매일', child: Text('매일')),
                  DropdownMenuItem(value: '평일', child: Text('평일')),
                  DropdownMenuItem(value: '주말', child: Text('주말')),
                  DropdownMenuItem(value: '월, 수, 금', child: Text('월, 수, 금')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _repeat = value);
                  }
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: _reminder,
                onChanged: (value) => setState(() => _reminder = value),
                title: const Text('리마인더 설정'),
                secondary: const Icon(Icons.notifications_active_rounded),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () {
                  widget.onSave(
                    Routine(
                      id: widget.routine?.id ?? 0,
                      type: _type,
                      timeLabel: _timeController.text.trim().isEmpty
                          ? '08:00'
                          : _timeController.text.trim(),
                      assignee: _assignee,
                      repeatLabel: _repeat,
                      reminder: _reminder,
                    ),
                  );
                },
                icon: const Icon(Icons.check_rounded),
                label: const Text('저장'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RecordsScreen extends StatelessWidget {
  const RecordsScreen({
    super.key,
    required this.records,
    required this.user,
    required this.onRecordAdded,
  });

  final List<RecordEntry> records;
  final UserProfile user;
  final ValueChanged<RecordEntry> onRecordAdded;

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      title: '기록',
      subtitle: '급식, 물, 화장실, 건강, 행동, 사진 일기를 저장합니다.',
      actions: [
        FilledButton.icon(
          onPressed: () => _openRecordSheet(context),
          icon: const Icon(Icons.add_rounded),
          label: const Text('기록 추가'),
        ),
      ],
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: RecordType.values
                .map(
                  (type) => Chip(
                    avatar: Icon(type.icon, size: 18),
                    label: Text(type.label),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 14),
          ...records.map(
            (record) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: RecordTile(record: record),
            ),
          ),
        ],
      ),
    );
  }

  void _openRecordSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => RecordEditorSheet(
        user: user,
        onSave: (record) {
          Navigator.of(context).pop();
          onRecordAdded(record);
        },
      ),
    );
  }
}

class RecordTile extends StatelessWidget {
  const RecordTile({super.key, required this.record});

  final RecordEntry record;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(child: Icon(record.type.icon)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          record.title,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                      Text(timeAgo(record.createdAt)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(record.note),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      Chip(label: Text(record.type.label)),
                      Chip(label: Text(record.actor)),
                      if (record.weight != null)
                        Chip(label: Text('${record.weight!.toStringAsFixed(1)}kg')),
                      if (record.hasPhoto)
                        const Chip(
                          avatar: Icon(Icons.photo_camera_rounded, size: 18),
                          label: Text('사진'),
                        ),
                    ],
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

class RecordEditorSheet extends StatefulWidget {
  const RecordEditorSheet({
    super.key,
    required this.user,
    required this.onSave,
  });

  final UserProfile user;
  final ValueChanged<RecordEntry> onSave;

  @override
  State<RecordEditorSheet> createState() => _RecordEditorSheetState();
}

class _RecordEditorSheetState extends State<RecordEditorSheet> {
  RecordType _type = RecordType.feeding;
  final TextEditingController _titleController =
      TextEditingController(text: '저녁 기록');
  final TextEditingController _noteController =
      TextEditingController(text: '특이사항 없음');
  final TextEditingController _weightController = TextEditingController();
  bool _hasPhoto = false;

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 18,
          right: 18,
          top: 18,
          bottom: MediaQuery.of(context).viewInsets.bottom + 18,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '기록 작성',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<RecordType>(
                value: _type,
                decoration: const InputDecoration(
                  labelText: '기록 종류',
                  prefixIcon: Icon(Icons.edit_note_rounded),
                ),
                items: RecordType.values
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(type.label),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _type = value);
                  }
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: '제목',
                  prefixIcon: Icon(Icons.title_rounded),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _noteController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: '메모',
                  prefixIcon: Icon(Icons.notes_rounded),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _weightController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: '체중 kg',
                  prefixIcon: Icon(Icons.monitor_weight_rounded),
                ),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: _hasPhoto,
                onChanged: (value) => setState(() => _hasPhoto = value),
                title: const Text('사진 일기 첨부'),
                secondary: const Icon(Icons.photo_camera_rounded),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () {
                  widget.onSave(
                    RecordEntry(
                      type: _type,
                      title: _titleController.text.trim().isEmpty
                          ? '${_type.label} 기록'
                          : _titleController.text.trim(),
                      note: _noteController.text.trim().isEmpty
                          ? '메모 없음'
                          : _noteController.text.trim(),
                      actor: widget.user.name,
                      createdAt: DateTime.now(),
                      weight: double.tryParse(_weightController.text.trim()),
                      hasPhoto: _hasPhoto || _type == RecordType.photo,
                    ),
                  );
                },
                icon: const Icon(Icons.save_rounded),
                label: const Text('저장'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FamilyScreen extends StatefulWidget {
  const FamilyScreen({
    super.key,
    required this.family,
    required this.activities,
    required this.chat,
    required this.onRoleChanged,
    required this.onInviteFamily,
    required this.onSendChat,
  });

  final List<FamilyMember> family;
  final List<FamilyActivity> activities;
  final List<ChatMessage> chat;
  final void Function(FamilyMember member, MemberRole role) onRoleChanged;
  final ValueChanged<String> onInviteFamily;
  final ValueChanged<String> onSendChat;

  @override
  State<FamilyScreen> createState() => _FamilyScreenState();
}

class _FamilyScreenState extends State<FamilyScreen> {
  final TextEditingController _inviteController =
      TextEditingController(text: '지민');
  final TextEditingController _chatController = TextEditingController();

  @override
  void dispose() {
    _inviteController.dispose();
    _chatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      title: '가족',
      subtitle: '초대, 역할, 활동 피드, 채팅을 관리합니다.',
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionHeader(
                    title: '가족 초대',
                    trailing: IconButton(
                      tooltip: '초대 링크 공유',
                      onPressed: _shareInvite,
                      icon: const Icon(Icons.ios_share_rounded),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _inviteController,
                          decoration: const InputDecoration(
                            labelText: '초대할 가족 이름',
                            prefixIcon: Icon(Icons.person_add_alt_rounded),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      FilledButton.icon(
                        onPressed: () {
                          final name = _inviteController.text.trim();
                          if (name.isNotEmpty) {
                            widget.onInviteFamily(name);
                            _inviteController.clear();
                          }
                        },
                        icon: const Icon(Icons.link_rounded),
                        label: const Text('초대'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SelectableText(
                    'https://with.app/invite/family-momo-2026',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          SectionHeader(title: '가족 역할'),
          const SizedBox(height: 8),
          ...widget.family.map(
            (member) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: MemberTile(
                member: member,
                onRoleChanged: (role) => widget.onRoleChanged(member, role),
              ),
            ),
          ),
          const SizedBox(height: 14),
          SectionHeader(title: '가족 채팅'),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _chatController,
                          decoration: const InputDecoration(
                            labelText: '메시지',
                            prefixIcon: Icon(Icons.chat_rounded),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton.filled(
                        tooltip: '전송',
                        onPressed: () {
                          final message = _chatController.text.trim();
                          if (message.isNotEmpty) {
                            widget.onSendChat(message);
                            _chatController.clear();
                          }
                        },
                        icon: const Icon(Icons.send_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...widget.chat.take(4).map(ChatBubble.new),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          SectionHeader(title: '활동 피드'),
          const SizedBox(height: 8),
          ...widget.activities.take(8).map(ActivityTile.new),
        ],
      ),
    );
  }

  void _shareInvite() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('초대 링크가 공유되었습니다.')),
    );
  }
}

class MemberTile extends StatelessWidget {
  const MemberTile({
    super.key,
    required this.member,
    required this.onRoleChanged,
  });

  final FamilyMember member;
  final ValueChanged<MemberRole> onRoleChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: member.color,
          foregroundColor: Colors.white,
          child: Text(firstCharacter(member.name)),
        ),
        title: Text(member.name),
        subtitle: Text('참여율 ${member.participation}%'),
        trailing: DropdownButton<MemberRole>(
          value: member.role,
          underline: const SizedBox.shrink(),
          items: MemberRole.values
              .map(
                (role) => DropdownMenuItem(
                  value: role,
                  child: Text(role.label),
                ),
              )
              .toList(),
          onChanged: (value) {
            if (value != null) {
              onRoleChanged(value);
            }
          },
        ),
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  const ChatBubble(this.message, {super.key});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.sender == '다은'
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        constraints: const BoxConstraints(maxWidth: 420),
        decoration: BoxDecoration(
          color: message.sender == '다은'
              ? Theme.of(context).colorScheme.primaryContainer
              : Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${message.sender} · ${timeAgo(message.createdAt)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 3),
            Text(message.message),
          ],
        ),
      ),
    );
  }
}

class StatsScreen extends StatelessWidget {
  const StatsScreen({
    super.key,
    required this.tasks,
    required this.records,
    required this.family,
  });

  final List<CareTask> tasks;
  final List<RecordEntry> records;
  final List<FamilyMember> family;

  @override
  Widget build(BuildContext context) {
    final completion = tasks.where((task) => task.done).length / tasks.length;
    final feedingRecords =
        records.where((record) => record.type == RecordType.feeding).length;
    final weightPoints = records
        .where((record) => record.weight != null)
        .map((record) => record.weight!)
        .toList()
        .reversed
        .toList();
    if (weightPoints.length < 2) {
      weightPoints.insertAll(0, [4.6, 4.7, 4.8]);
    }

    return ScreenScaffold(
      title: '통계',
      subtitle: '완료율, 기록, 체중, 가족 참여율을 한눈에 봅니다.',
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 760;
              final cards = [
                StatCard(
                  icon: Icons.check_circle_rounded,
                  title: '루틴 완료율',
                  value: '${(completion * 100).round()}%',
                  detail: '${tasks.where((task) => task.done).length}/${tasks.length} 완료',
                ),
                StatCard(
                  icon: Icons.restaurant_menu_rounded,
                  title: '급식 기록',
                  value: '$feedingRecords회',
                  detail: '오늘 가족 입력 기준',
                ),
              ];
              if (wide) {
                return Row(
                  children: [
                    Expanded(child: cards[0]),
                    const SizedBox(width: 12),
                    Expanded(child: cards[1]),
                  ],
                );
              }
              return Column(
                children: [
                  cards[0],
                  const SizedBox(height: 12),
                  cards[1],
                ],
              );
            },
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeader(title: '체중 변화'),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 180,
                    child: CustomPaint(
                      painter: WeightChartPainter(
                        points: weightPoints,
                        color: Theme.of(context).colorScheme.primary,
                        gridColor: Theme.of(context).colorScheme.outlineVariant,
                      ),
                      child: const SizedBox.expand(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeader(title: '가족 참여율'),
                  const SizedBox(height: 12),
                  ...family.map(
                    (member) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: ProgressRow(
                        label: member.name,
                        value: member.participation / 100,
                        valueLabel: '${member.participation}%',
                        color: member.color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MyPageScreen extends StatelessWidget {
  const MyPageScreen({
    super.key,
    required this.user,
    required this.cat,
    required this.notificationSettings,
    required this.darkMode,
    required this.onCatSaved,
    required this.onUserSaved,
    required this.onNotificationChanged,
    required this.onDarkModeChanged,
    required this.onLogout,
    required this.onDeleteAccount,
  });

  final UserProfile user;
  final CatProfile cat;
  final Map<String, bool> notificationSettings;
  final bool darkMode;
  final ValueChanged<CatProfile> onCatSaved;
  final ValueChanged<UserProfile> onUserSaved;
  final void Function(String key, bool value) onNotificationChanged;
  final ValueChanged<bool> onDarkModeChanged;
  final VoidCallback onLogout;
  final VoidCallback onDeleteAccount;

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      title: '마이페이지',
      subtitle: '프로필, 알림, 화면 설정, 계정을 관리합니다.',
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  UserAvatar(user: user, size: 64),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.name,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        Text(user.email),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: '사용자 프로필 수정',
                    onPressed: () => _openUserEditor(context),
                    icon: const Icon(Icons.edit_rounded),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  CatAvatar(color: cat.photoColor, size: 64),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cat.name,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        Text('${cat.age}살 · ${cat.sex} · ${cat.breed}'),
                        Text('${cat.weight.toStringAsFixed(1)}kg'),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: '고양이 정보 수정',
                    onPressed: () => _openCatEditor(context),
                    icon: const Icon(Icons.edit_rounded),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  value: darkMode,
                  onChanged: onDarkModeChanged,
                  title: const Text('다크모드 설정'),
                  secondary: const Icon(Icons.dark_mode_rounded),
                ),
                const Divider(height: 1),
                ...notificationSettings.entries.map(
                  (entry) => SwitchListTile(
                    value: entry.value,
                    onChanged: (value) =>
                        onNotificationChanged(entry.key, value),
                    title: Text(entry.key),
                    secondary: Icon(_notificationIcon(entry.key)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.tonalIcon(
            onPressed: onLogout,
            icon: const Icon(Icons.logout_rounded),
            label: const Text('로그아웃'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () => _confirmDelete(context),
            icon: const Icon(Icons.person_remove_alt_1_rounded),
            label: const Text('회원 탈퇴'),
          ),
        ],
      ),
    );
  }

  IconData _notificationIcon(String key) {
    if (key.contains('급식')) {
      return Icons.restaurant_rounded;
    }
    if (key.contains('물')) {
      return Icons.water_drop_rounded;
    }
    if (key.contains('청소')) {
      return Icons.cleaning_services_rounded;
    }
    if (key.contains('약')) {
      return Icons.medication_rounded;
    }
    if (key.contains('감정')) {
      return Icons.sentiment_satisfied_alt_rounded;
    }
    if (key.contains('긴급')) {
      return Icons.emergency_rounded;
    }
    return Icons.notifications_active_rounded;
  }

  void _openCatEditor(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: CatSetupScreen(
          title: '고양이 정보 수정',
          actionLabel: '수정 저장',
          initialCat: cat,
          onSave: (saved) {
            Navigator.of(context).pop();
            onCatSaved(saved);
          },
        ),
      ),
    );
  }

  void _openUserEditor(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => UserEditorSheet(
        user: user,
        onSave: (saved) {
          Navigator.of(context).pop();
          onUserSaved(saved);
        },
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('회원 탈퇴'),
        content: const Text('프로토타입 계정과 등록된 고양이 정보를 초기화할까요?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('취소'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              onDeleteAccount();
            },
            child: const Text('탈퇴'),
          ),
        ],
      ),
    );
  }
}

class UserEditorSheet extends StatefulWidget {
  const UserEditorSheet({
    super.key,
    required this.user,
    required this.onSave,
  });

  final UserProfile user;
  final ValueChanged<UserProfile> onSave;

  @override
  State<UserEditorSheet> createState() => _UserEditorSheetState();
}

class _UserEditorSheetState extends State<UserEditorSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late Color _color;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.name);
    _emailController = TextEditingController(text: widget.user.email);
    _color = widget.user.photoColor;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 18,
          right: 18,
          top: 18,
          bottom: MediaQuery.of(context).viewInsets.bottom + 18,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '사용자 프로필 수정',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 14),
              Center(child: UserAvatar(user: widget.user, size: 76, color: _color)),
              const SizedBox(height: 10),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  _ColorPickButton(
                    color: const Color(0xFF2A9D8F),
                    selected: _color == const Color(0xFF2A9D8F),
                    onTap: () => setState(() => _color = const Color(0xFF2A9D8F)),
                  ),
                  _ColorPickButton(
                    color: const Color(0xFFE76F51),
                    selected: _color == const Color(0xFFE76F51),
                    onTap: () => setState(() => _color = const Color(0xFFE76F51)),
                  ),
                  _ColorPickButton(
                    color: const Color(0xFF577590),
                    selected: _color == const Color(0xFF577590),
                    onTap: () => setState(() => _color = const Color(0xFF577590)),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: '이름',
                  prefixIcon: Icon(Icons.badge_rounded),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: '이메일',
                  prefixIcon: Icon(Icons.mail_outline_rounded),
                ),
              ),
              const SizedBox(height: 14),
              FilledButton.icon(
                onPressed: () {
                  widget.onSave(
                    UserProfile(
                      name: _nameController.text.trim().isEmpty
                          ? widget.user.name
                          : _nameController.text.trim(),
                      email: _emailController.text.trim().isEmpty
                          ? widget.user.email
                          : _emailController.text.trim(),
                      photoColor: _color,
                    ),
                  );
                },
                icon: const Icon(Icons.save_rounded),
                label: const Text('저장'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RiskPanel extends StatelessWidget {
  const RiskPanel({super.key, required this.risks});

  final List<RiskItem> risks;

  @override
  Widget build(BuildContext context) {
    if (risks.isEmpty) {
      return InfoBanner(
        icon: Icons.verified_rounded,
        title: '위험 상태 없음',
        detail: '현재 감지된 누락이나 중복 케어가 없습니다.',
      );
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: '위험 상태 알림',
              trailing: Chip(label: Text('${risks.length}건')),
            ),
            const SizedBox(height: 8),
            ...risks.map(
              (risk) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(child: Icon(risk.icon)),
                title: Text(risk.title),
                subtitle: Text(risk.detail),
                trailing: Chip(label: Text(risk.level)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ActivityTile extends StatelessWidget {
  const ActivityTile(this.activity, {super.key});

  final FamilyActivity activity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: ListTile(
          leading: CircleAvatar(child: Icon(activity.icon)),
          title: Text(activity.title),
          subtitle: Text('${activity.detail} · ${activity.actor}'),
          trailing: Text(timeAgo(activity.createdAt)),
        ),
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.detail,
  });

  final IconData icon;
  final String title;
  final String value;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            CircleAvatar(child: Icon(icon)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  Text(detail),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProgressRow extends StatelessWidget {
  const ProgressRow({
    super.key,
    required this.label,
    required this.value,
    required this.valueLabel,
    required this.color,
  });

  final String label;
  final double value;
  final String valueLabel;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label)),
            Text(valueLabel),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 10,
            color: color,
            backgroundColor: color.withOpacity(0.16),
          ),
        ),
      ],
    );
  }
}

class ScreenScaffold extends StatelessWidget {
  const ScreenScaffold({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.actions = const [],
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 10),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 3),
                      Text(subtitle!),
                    ],
                  ],
                ),
              ),
              if (actions.isNotEmpty) ...[
                const SizedBox(width: 12),
                Wrap(spacing: 8, children: actions),
              ],
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(child: child),
      ],
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.trailing,
  });

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class InfoBanner extends StatelessWidget {
  const InfoBanner({
    super.key,
    required this.icon,
    required this.title,
    required this.detail,
  });

  final IconData icon;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            CircleAvatar(child: Icon(icon)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 3),
                  Text(detail),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SyncChip extends StatelessWidget {
  const SyncChip({super.key, required this.lastSyncedAt});

  final DateTime lastSyncedAt;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: const Icon(Icons.sync_rounded, size: 18),
      label: Text('동기화 ${timeAgo(lastSyncedAt)}'),
    );
  }
}

class CatAvatar extends StatelessWidget {
  const CatAvatar({
    super.key,
    required this.color,
    this.size = 48,
  });

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        Icons.pets_rounded,
        color: Colors.white,
        size: size * 0.48,
      ),
    );
  }
}

class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    required this.user,
    this.size = 48,
    this.color,
  });

  final UserProfile user;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final displayColor = color ?? user.photoColor;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: displayColor,
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(
        firstCharacter(user.name),
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.36,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _ColorPickButton extends StatelessWidget {
  const _ColorPickButton({
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: selected
                ? Theme.of(context).colorScheme.onSurface
                : Colors.transparent,
            width: 3,
          ),
        ),
        child: selected
            ? const Icon(Icons.check_rounded, color: Colors.white, size: 20)
            : null,
      ),
    );
  }
}

class CatCharacter extends StatelessWidget {
  const CatCharacter({
    super.key,
    required this.color,
    required this.emotion,
    required this.size,
  });

  final Color color;
  final CatEmotion emotion;
  final double size;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 260),
      width: size,
      height: size,
      child: CustomPaint(
        painter: CatCharacterPainter(
          color: color,
          emotion: emotion,
          lineColor: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}

class CatCharacterPainter extends CustomPainter {
  CatCharacterPainter({
    required this.color,
    required this.emotion,
    required this.lineColor,
  });

  final Color color;
  final CatEmotion emotion;
  final Color lineColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final line = Paint()
      ..color = lineColor.withOpacity(0.78)
      ..strokeWidth = size.width * 0.025
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final fill = Paint()..color = Colors.white.withOpacity(0.86);

    final center = Offset(size.width / 2, size.height * 0.54);
    final radius = size.width * 0.36;

    final leftEar = Path()
      ..moveTo(size.width * 0.24, size.height * 0.34)
      ..lineTo(size.width * 0.31, size.height * 0.05)
      ..lineTo(size.width * 0.45, size.height * 0.27)
      ..close();
    final rightEar = Path()
      ..moveTo(size.width * 0.76, size.height * 0.34)
      ..lineTo(size.width * 0.69, size.height * 0.05)
      ..lineTo(size.width * 0.55, size.height * 0.27)
      ..close();
    canvas.drawPath(leftEar, paint);
    canvas.drawPath(rightEar, paint);
    canvas.drawCircle(center, radius, paint);
    canvas.drawCircle(Offset(size.width * 0.37, size.height * 0.52),
        size.width * 0.055, fill);
    canvas.drawCircle(Offset(size.width * 0.63, size.height * 0.52),
        size.width * 0.055, fill);

    final eyeY = size.height * 0.52;
    if (emotion == CatEmotion.sleepy) {
      canvas.drawLine(
        Offset(size.width * 0.32, eyeY),
        Offset(size.width * 0.43, eyeY),
        line,
      );
      canvas.drawLine(
        Offset(size.width * 0.57, eyeY),
        Offset(size.width * 0.68, eyeY),
        line,
      );
    } else {
      canvas.drawCircle(Offset(size.width * 0.37, eyeY), size.width * 0.018, line);
      canvas.drawCircle(Offset(size.width * 0.63, eyeY), size.width * 0.018, line);
    }

    final nose = Path()
      ..moveTo(size.width * 0.49, size.height * 0.6)
      ..lineTo(size.width * 0.51, size.height * 0.6)
      ..lineTo(size.width * 0.5, size.height * 0.625)
      ..close();
    canvas.drawPath(nose, Paint()..color = lineColor.withOpacity(0.7));

    final mouth = Path();
    if (emotion == CatEmotion.happy) {
      mouth.moveTo(size.width * 0.43, size.height * 0.66);
      mouth.quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.73,
        size.width * 0.57,
        size.height * 0.66,
      );
    } else if (emotion == CatEmotion.hungry || emotion == CatEmotion.lonely) {
      mouth.addOval(
        Rect.fromCenter(
          center: Offset(size.width * 0.5, size.height * 0.68),
          width: size.width * 0.08,
          height: size.height * 0.06,
        ),
      );
    } else {
      mouth.moveTo(size.width * 0.43, size.height * 0.69);
      mouth.quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.64,
        size.width * 0.57,
        size.height * 0.69,
      );
    }
    canvas.drawPath(mouth, line);

    for (final side in [-1, 1]) {
      final x = size.width * (side == -1 ? 0.33 : 0.67);
      canvas.drawLine(
        Offset(x, size.height * 0.62),
        Offset(x + side * size.width * 0.18, size.height * 0.58),
        line,
      );
      canvas.drawLine(
        Offset(x, size.height * 0.66),
        Offset(x + side * size.width * 0.18, size.height * 0.66),
        line,
      );
      canvas.drawLine(
        Offset(x, size.height * 0.70),
        Offset(x + side * size.width * 0.18, size.height * 0.74),
        line,
      );
    }

    if (emotion == CatEmotion.happy) {
      final sparkle = Paint()
        ..color = Colors.amber
        ..strokeWidth = size.width * 0.018
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(
        Offset(size.width * 0.78, size.height * 0.24),
        Offset(size.width * 0.84, size.height * 0.24),
        sparkle,
      );
      canvas.drawLine(
        Offset(size.width * 0.81, size.height * 0.2),
        Offset(size.width * 0.81, size.height * 0.28),
        sparkle,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CatCharacterPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.emotion != emotion ||
        oldDelegate.lineColor != lineColor;
  }
}

class WeightChartPainter extends CustomPainter {
  WeightChartPainter({
    required this.points,
    required this.color,
    required this.gridColor,
  });

  final List<double> points;
  final Color color;
  final Color gridColor;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;
    for (var i = 0; i < 4; i++) {
      final y = size.height * (i + 1) / 5;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final minValue = points.reduce(math.min) - 0.2;
    final maxValue = points.reduce(math.max) + 0.2;
    final path = Path();
    final dotPaint = Paint()..color = color;
    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    for (var i = 0; i < points.length; i++) {
      final x = points.length == 1 ? size.width / 2 : i * size.width / (points.length - 1);
      final normalized = (points[i] - minValue) / (maxValue - minValue);
      final y = size.height - normalized * size.height;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
      canvas.drawCircle(Offset(x, y), 5, dotPaint);
    }
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant WeightChartPainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.color != color ||
        oldDelegate.gridColor != gridColor;
  }
}

String timeAgo(DateTime dateTime) {
  final diff = DateTime.now().difference(dateTime);
  if (diff.inMinutes < 1) {
    return '방금';
  }
  if (diff.inMinutes < 60) {
    return '${diff.inMinutes}분 전';
  }
  if (diff.inHours < 24) {
    return '${diff.inHours}시간 전';
  }
  return '${diff.inDays}일 전';
}

String firstCharacter(String value) {
  final trimmed = value.trim();
  if (trimmed.isEmpty) {
    return '?';
  }
  return String.fromCharCode(trimmed.runes.first);
}
