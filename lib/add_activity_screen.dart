import 'package:flutter/material.dart';

class AddActivityScreen extends StatefulWidget {
  final Function(Map<String, String>) onAddActivity;

  const AddActivityScreen({super.key, required this.onAddActivity});

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final _formKey = GlobalKey<FormState>();
  String _title = '';
  String _description = '';
  String _location = '';
  String _type = 'วิชาการ';
  String _date = '4 กันยายน 2568';
  String _time = '11:05 น.';
  String _imageUrl = ''; // เปลี่ยนเป็น String เพื่อเก็บ URL

  final List<String> _activityTypes = ['วิชาการ', 'กีฬา', 'ดนตรี', 'ศิลปะ'];

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final newActivity = {
        'title': _title,
        'description': _description,
        'type': _type,
        'date': '$_date, $_time น.',
        'location': _location,
        'imageUrl': _imageUrl, // ใช้ imageUrl ที่ได้จาก TextFormField
      };

      widget.onAddActivity(newActivity);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('เพิ่มกิจกรรม "$_title" เรียบร้อยแล้ว!')),
      );

      Navigator.pop(context);
    }
  }

  Future<void> _presentDatePicker() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );
    if (pickedDate == null) return;
    setState(() {
      _date = '${pickedDate.day} ${pickedDate.month} ${pickedDate.year}';
    });
  }

  Future<void> _presentTimePicker() async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime == null) return;
    setState(() {
      _time = pickedTime.format(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เพิ่มกิจกรรมใหม่'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _buildLabeledTextField(
                  label: 'ชื่อกิจกรรม',
                  onSaved: (value) => _title = value!,
                  validator: (value) => value!.isEmpty ? 'กรุณาใส่ชื่อกิจกรรม' : null,
                ),
                const SizedBox(height: 16),
                _buildLabeledTextField(
                  label: 'รายละเอียด',
                  maxLines: 3,
                  onSaved: (value) => _description = value!,
                  validator: (value) => value!.isEmpty ? 'กรุณาใส่รายละเอียด' : null,
                ),
                const SizedBox(height: 16),
                // เปลี่ยนเป็น TextFormField สำหรับรับ URL รูปภาพ
                _buildLabeledTextField(
                  label: 'URL รูปภาพ',
                  onSaved: (value) => _imageUrl = value!,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'กรุณาใส่ URL รูปภาพ';
                    }
                    if (!value.startsWith('http')) {
                      return 'กรุณาใส่ URL ที่ถูกต้อง';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _buildLabeledTextField(
                  label: 'สถานที่',
                  onSaved: (value) => _location = value!,
                  validator: (value) => value!.isEmpty ? 'กรุณาใส่สถานที่' : null,
                  prefixIcon: Icons.location_on,
                ),
                const SizedBox(height: 16),
                _buildDropdownField(),
                const SizedBox(height: 16),
                _buildDateTimeRow(),
                const SizedBox(height: 24),
                Center(
                  child: ElevatedButton.icon(
                    onPressed: _saveForm,
                    icon: const Icon(Icons.save),
                    label: const Text('บันทึกกิจกรรม'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabeledTextField({
    required String label,
    int? maxLines,
    IconData? prefixIcon,
    required void Function(String?) onSaved,
    String? Function(String?)? validator,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextFormField(
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
            border: const OutlineInputBorder(),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          maxLines: maxLines,
          onSaved: onSaved,
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildDropdownField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'ประเภทกิจกรรม',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(4),
          ),
          child: DropdownButtonFormField<String>(
            value: _type,
            decoration: const InputDecoration(
              border: InputBorder.none,
              prefixIcon: Icon(Icons.category),
            ),
            items: _activityTypes
                .map((type) => DropdownMenuItem(
                      value: type,
                      child: Text(type),
                    ))
                .toList(),
            onChanged: (value) {
              setState(() {
                _type = value!;
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDateTimeRow() {
    return Row(
      children: [
        const Text(
          'วันที่: ',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Expanded(
          child: TextButton.icon(
            onPressed: _presentDatePicker,
            icon: const Icon(Icons.calendar_today),
            label: Text(_date),
          ),
        ),
        const Text(
          'เวลา: ',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Expanded(
          child: TextButton.icon(
            onPressed: _presentTimePicker,
            icon: const Icon(Icons.access_time),
            label: Text(_time),
          ),
        ),
      ],
    );
  }
}