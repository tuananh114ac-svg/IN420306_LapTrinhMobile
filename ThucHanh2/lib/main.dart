import 'package:flutter/material.dart';

void main() {
  runApp(const Lab2App());
}

class Lab2App extends StatelessWidget {
  const Lab2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Thực hành 2',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const Lab2HomeScreen(),
    );
  }
}

class Lab2HomeScreen extends StatefulWidget {
  const Lab2HomeScreen({super.key});

  @override
  State<Lab2HomeScreen> createState() => _Lab2HomeScreenState();
}

class _Lab2HomeScreenState extends State<Lab2HomeScreen> {
  int _currentIndex = 0;
  int _selectedDrawerIndex = 0;

  final List<String> _drawerTitles = const [
    'Hộp thư',
    'Chính',
    'Mạng xã hội',
    'Khuyến mãi',
  ];

  @override
  Widget build(BuildContext context) {
    final scaffold = Scaffold(
      appBar: AppBar(
        title: const Text('Phạm Nguyễn Tuấn Anh'),
        bottom: _currentIndex == 0
            ? const TabBar(
          tabs: [
            Tab(icon: Icon(Icons.directions_car), text: 'Xe hơi'),
            Tab(icon: Icon(Icons.train), text: 'Tàu hỏa'),
            Tab(icon: Icon(Icons.directions_bike), text: 'Xe đạp'),
          ],
        )
            : null,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text('Phạm Nguyễn Tuấn Anh'),
              accountEmail: Text('MSSV: 0024416676 • ĐHCNTT24A-IT'),
              currentAccountPicture: CircleAvatar(
                child: Icon(Icons.person, size: 36),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.inbox),
              title: const Text('Hộp thư'),
              selected: _selectedDrawerIndex == 0,
              onTap: () => _onSelectDrawer(0),
            ),
            ListTile(
              leading: const Icon(Icons.mail),
              title: const Text('Chính'),
              selected: _selectedDrawerIndex == 1,
              onTap: () => _onSelectDrawer(1),
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Mạng xã hội'),
              selected: _selectedDrawerIndex == 2,
              onTap: () => _onSelectDrawer(2),
            ),
            ListTile(
              leading: const Icon(Icons.local_offer),
              title: const Text('Khuyến mãi'),
              selected: _selectedDrawerIndex == 3,
              onTap: () => _onSelectDrawer(3),
            ),
          ],
        ),
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang chủ'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Tìm kiếm'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Chụp ảnh'),
        ],
      ),
    );

    if (_currentIndex == 0) {
      return DefaultTabController(
        length: 3,
        child: scaffold,
      );
    }
    return scaffold;
  }

  void _onSelectDrawer(int index) {
    setState(() => _selectedDrawerIndex = index);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Mục đã chọn: ${_drawerTitles[index]}')),
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return const TabBarView(
          children: [
            _TravelTabView(icon: Icons.directions_car, label: 'Du lịch Xe hơi'),
            _TravelTabView(icon: Icons.train, label: 'Du lịch Tàu hỏa'),
            _TravelTabView(icon: Icons.directions_bike, label: 'Du lịch Xe đạp'),
          ],
        );
      case 1:
        return const UserFormScreen();
      default:
        return const Center(
          child: Text('Chụp ảnh'),
        );
    }
  }
}

class _TravelTabView extends StatelessWidget {
  final IconData icon;
  final String label;

  const _TravelTabView({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 128, color: Colors.indigo),
          const SizedBox(height: 16),
          Text(
            label,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
class UserFormScreen extends StatefulWidget {
  const UserFormScreen({super.key});

  @override
  State<UserFormScreen> createState() => _UserFormScreenState();
}

class _UserFormScreenState extends State<UserFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _lastNameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _birthDateController = TextEditingController();

  String _gender = 'Nam';
  double _age = 20;

  @override
  void dispose() {
    _lastNameController.dispose();
    _firstNameController.dispose();
    _birthDateController.dispose();
    super.dispose();
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 20, now.month, now.day),
      firstDate: DateTime(1920),
      lastDate: now,
    );
    if (picked != null) {
      setState(() {
        _birthDateController.text =
        '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
      });
    }
  }

  String? _minLengthValidator(String? value) {
    final text = value?.trim() ?? '';
    if (text.length <= 3) {
      return 'Phải nhập > 3 ký tự';
    }
    return null;
  }

  void _submitForm() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final fullName =
        '${_lastNameController.text.trim()} ${_firstNameController.text.trim()}';
    final birthDate = _birthDateController.text.trim();
    final ageInt = _age.round();

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Chúc mừng!'),
        content: Text(
          'Đăng ký thành công:\n'
              '• Họ tên: $fullName\n'
              '• Giới tính: $_gender\n'
              '• Tuổi: $ageInt\n'
              '• Ngày sinh: $birthDate',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );

    _formKey.currentState?.reset();
    _lastNameController.clear();
    _firstNameController.clear();
    _birthDateController.clear();
    setState(() {
      _gender = 'Nam';
      _age = 20;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Biểu mẫu thông tin người dùng',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _lastNameController,
                    decoration: const InputDecoration(
                      labelText: 'Họ',
                      border: OutlineInputBorder(),
                    ),
                    validator: _minLengthValidator,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _firstNameController,
                    decoration: const InputDecoration(
                      labelText: 'Tên',
                      border: OutlineInputBorder(),
                    ),
                    validator: _minLengthValidator,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Giới tính',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            Row(
              children: [
                Radio<String>(
                  value: 'Nam',
                  groupValue: _gender,
                  onChanged: (val) => setState(() => _gender = val ?? 'Nam'),
                ),
                const Text('Nam'),
                const SizedBox(width: 24),
                Radio<String>(
                  value: 'Nữ',
                  groupValue: _gender,
                  onChanged: (val) => setState(() => _gender = val ?? 'Nữ'),
                ),
                const Text('Nữ'),
              ],
            ),
            const SizedBox(height: 8),
            Text('Độ tuổi: ${_age.round()}'),
            Slider(
              min: 0,
              max: 100,
              divisions: 100,
              value: _age,
              label: _age.round().toString(),
              onChanged: (val) => setState(() => _age = val),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _birthDateController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'Ngày sinh',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: _pickBirthDate,
                ),
              ),
              onTap: _pickBirthDate,
              validator: (val) => (val == null || val.trim().isEmpty)
                  ? 'Vui lòng chọn ngày sinh'
                  : null,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _submitForm,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text('Gửi thông tin'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}