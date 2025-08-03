import 'package:flutter/material.dart';

class from extends StatefulWidget {
  const from({super.key});

  @override
  State<from> createState() => _fromState();
}

class _fromState extends State<from> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _cours = TextEditingController();
  final _nameCours = TextEditingController();
  List<String> advisors = [];
  bool? _advisor1 = false;
  String? _term;

  List<String> _terms = ['ภาคเรียนที่1', 'ภาคเรียนที่2', 'ภาคเรียนที่3'];

  Map<String, dynamic>? _submittedData;

void _showConfirmDialog(Map<String, dynamic> data) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text("ยืนยันข้อมูล"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: data.entries.map((entry) => Text("${entry.key}: ${entry.value}")).toList(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("ยกเลิก"),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            _showAlert("ลงทะเบียนเรียบร้อยแล้ว");
          },
          child: Text("ยืนยัน"),
        ),
      ],
    ),
  );
}

  void _showAlert(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("แจ้งเตือน"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("ตกลง"),
          ),
        ],
      ),
    );
  }

  void _submitForm() {
    String name = _nameController.text.trim();

    if (_term == null) {
      _showAlert("กรุณาเลือกภาคเรียน");
      return;
    }

    if (_advisor1 != true) {
      _showAlert("กรุณายอมรับเงื่อนไขการลงทะเบียน");
      return;
    }

    if (_formKey.currentState!.validate()) {
     Map<String, dynamic> formData  = {
          'ชื่อ-นามสกุล': _nameController.text,
          'ภาคเรียน': _term,
          'รหัสวิชา': _cours.text,
          'ชื่อวิชา': _nameCours.text,
          'ยอมรับเงื่อนไขการลงทะเบียน': advisors.isNotEmpty
              ? advisors.join(', ')
              : '-',
      };
        setState(() {
      _submittedData = formData;
        
      });
       _showConfirmDialog(formData);
      }
      
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text("ชื่อ-นามสกุล"),
              TextFormField(
                controller: _nameController,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return "กรุณากรอกชื่อ-นามสกุล";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              DropdownButtonFormField<String>(
                items: _terms.map((value) {
                  return DropdownMenuItem(value: value, child: Text(value));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _term = value;
                  });
                },
                decoration: InputDecoration(labelText: 'เลือกภาคเรียน'),
              ),
              SizedBox(height: 16),

              Text("รหัสวิชา"),
              TextFormField(
                controller: _cours,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return "กรุณากรอกรหัสวิชา";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              Text("ชื่อวิชา"),
              TextFormField(
                controller: _nameCours,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return "กรุณากรอกชื่อวิชา";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              CheckboxListTile(
                title: Text("ยอมรับเงื่อนไขการลงทะเบียน"),
                value: _advisor1,
                onChanged: (value) {
                  setState(() {
                    _advisor1 = value;
                    if (value == true) {
                      if (!advisors.contains("ยอมรับเงื่อนไขการลงทะเบียน")) {
                        advisors.add("ยอมรับเงื่อนไขการลงทะเบียน");
                      }
                    } else {
                      advisors.remove("ยอมรับเงื่อนไขการลงทะเบียน");
                    }
                  });
                },
              ),
              SizedBox(height: 16),

              ElevatedButton(
                onPressed: _submitForm, 
                child: Text("ลงทะเบียน"),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
