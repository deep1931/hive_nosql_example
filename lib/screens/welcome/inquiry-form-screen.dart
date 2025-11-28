import 'package:flutter/material.dart';
import 'package:flutter_icons/flutter_icons.dart';
import 'package:tax/helper/helper.dart';
import 'package:tax/widgets/custom_widgets.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../helper/colors.dart'; // [web:11]

class InquiryFormScreen extends StatefulWidget {
  const InquiryFormScreen({Key? key}) : super(key: key); // [web:11]
  @override
  State<InquiryFormScreen> createState() =>
      _InquiryFormScreenState(); // [web:11]
}

class _InquiryFormScreenState extends State<InquiryFormScreen> {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final budgetCtrl = TextEditingController(); // [web:11]

  String? projectType;
  String? projectScope; // [web:15]

  final projectTypes = const [
    'Residential',
    'Commercial',
    'Renovation',
    'New Build'
  ];
  final scopes = const [
    'Design & Build',
    'Construction Only',
    'Consultation'
  ]; // [web:15]

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    budgetCtrl.dispose();
    super.dispose();
  } // [web:11]

  InputDecoration get _decoration => const InputDecoration(
        filled: true,
        fillColor: Color(0xFFF7F7F7),
        hintStyle: TextStyle(color: Colors.black54),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: Color(0xFFE5E7EB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(color: Color(0xFF2F5D3B), width: 1.2),
        ),
      ); // [web:15]

  @override
  Widget build(BuildContext context) {
    //final primary = const Color(0xFF2F5D3B);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                children: [
                  const SizedBox(height: 8),

                  Image.asset(
                    'assets/images/stonex-s.png',
                    width: 70,
                  ),

                  const SizedBox(height: 12),
                  textView("Let's Start Building\nTogether",
                      textAlign: TextAlign.center,
                      alignment: Alignment.center,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      height: 1.25),
                  // [web:11]
                  const SizedBox(height: 24),

                  // Name
                  TextField(
                    style: TextStyle(color: Colors.black87),

                    controller: nameCtrl,
                    keyboardType: TextInputType.name,
                    decoration: _decoration.copyWith(hintText: 'Name'),
                  ),
                  // [web:11]
                  const SizedBox(height: 12),

                  // Email
                  TextField(
                    style: TextStyle(color: Colors.black87),

                    controller: emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: _decoration.copyWith(hintText: 'Email'),
                  ),
                  // [web:11]
                  const SizedBox(height: 12),

                  // Project Type dropdown
                Theme(
                  data: Theme.of(context).copyWith(
                    canvasColor: Colors.white, // Dropdown menu background
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButtonFormField<String>(
                      isExpanded: true,
                      value: projectType,
                      hint: const Text(
                        'Select Project Type',
                        style: TextStyle(color: Colors.black54), // 👈 Hint color
                      ),
                      decoration: const InputDecoration(
                        filled: true,
                        fillColor: Color(0xFFF7F7F7),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                          borderSide: BorderSide(color: Color(0xFFE5E7EB)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                          borderSide: BorderSide(color: Color(0xFF2F5D3B), width: 1.2),
                        ),
                      ),
                      icon: const Icon(Icons.keyboard_arrow_down_rounded),
                      style: const TextStyle( // 👈 Selected value color
                        color: Colors.black,
                        fontSize: 16,
                      ),
                      items: projectTypes
                          .map(
                            (e) => DropdownMenuItem<String>(
                          value: e,
                          child: Text(
                            e,
                            style: const TextStyle(color: Colors.black), // Dropdown item color
                          ),
                        ),
                      )
                          .toList(),
                      onChanged: (v) => setState(() => projectType = v),
                    ),
                  ),
                ),
                  const SizedBox(height: 12),

                  // Project Scope dropdown with trailing share icon
                Stack(
                  alignment: Alignment.centerRight,
                  children: [
                    Theme(
                      data: Theme.of(context).copyWith(
                        canvasColor: Colors.white, // dropdown background color
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButtonFormField<String>(
                          isExpanded: true,
                          value: projectScope,
                          hint: const Text(
                            'Project Type (Dropdown)', // 👈 hint shown properly
                            style: TextStyle(color: Colors.black54),
                          ),
                          decoration: _decoration.copyWith(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          ),
                          icon: const SizedBox(), // 👈 remove default dropdown icon (we’ll add custom one)
                          style: const TextStyle(
                            color: Colors.black, // 👈 selected value color
                            fontSize: 16,
                          ),
                          items: scopes
                              .map(
                                (e) => DropdownMenuItem<String>(
                              value: e,
                              child: Text(
                                e,
                                style: const TextStyle(color: Colors.black),
                              ),
                            ),
                          )
                              .toList(),
                          onChanged: (v) => setState(() => projectScope = v),
                        ),
                      ),
                    ),

                    // 👇 Your custom icon
                    const Padding(
                      padding: EdgeInsets.only(right: 12),
                      child: Icon(
                        Icons.share_outlined,
                        size: 20,
                        color: Color(0xFF9BA3AF),
                      ),
                    ),
                  ],
                ),
                  // [web:14][web:15]
                  const SizedBox(height: 12),

                  // Budget
                  TextField(
                    controller: budgetCtrl,
                    keyboardType: TextInputType.number,
                    style: TextStyle(color: Colors.black87),
                    decoration: _decoration.copyWith(
                      hintText: 'Budget (Rang)',
                      prefixIcon: const Padding(
                        padding: EdgeInsets.only(left: 12, right: 8),
                        child: Icon(FlutterIcons.currency_usd_mco,
                            color: Color(0xFF9BA3AF)),
                      ),
                      prefixIconConstraints:
                          const BoxConstraints(minWidth: 0, minHeight: 0),
                    ),
                  ),
                  // [web:11]

                  const SizedBox(height: 20),

                  // Submit Inquiry
                  SizedBox(
                    height: 54,
                    width: 199,
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary,

                          elevation: 3,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28)),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        onPressed: () {},
                        child: textView('Submit Inquiry',
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            alignment: Alignment.center,
                            color: Colors.white)),
                  ),
                  // [web:15]

                  const SizedBox(height: 18),

                  const Text('Alternative Contacts',
                      style: TextStyle(fontSize: 14, color: Color(0xFF6B7280))),
                  // [web:11]
                  const SizedBox(height: 10),

                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      runSpacing: 12,
                      spacing: 16,
                      children:  [
                        _ContactChip(icon: Icons.call, label: '09 298 1313',onTap: () async {

                          String url = 'tel:092981313';
                          launchCall(url);

                        },),
                        _ContactChip(
                            icon: Icons.alternate_email,
                            label: 'info@stonexgroup.co.nz',onTap: (){

                          launchEmail(
                            to: 'info@stonexgroup.co.nz',
                            subject: 'Project Inquiry',
                            body: 'Hi, I would like to discuss a new project.',
                          );
                        },),
                      ],
                    ),
                  ),
                  // [web:11]

                  const SizedBox(height: 18),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                          onPressed: () {
                            launchUrlString("https://stonexhomes.co.nz");
                          },
                          child: const Text('Website')),
                      Row(
                        children: const [
                          Icon(Icons.facebook_outlined,
                              color: Color(0xFF9BA3AF)),
                          SizedBox(width: 18),
                          Icon(FlutterIcons.instagram_ant,
                              color: Color(0xFF9BA3AF)),
                          SizedBox(width: 18),
                          Icon(FlutterIcons.youtube_ant,
                              color: Color(0xFF9BA3AF)),
                        ],
                      ),
                    ],
                  ),
                  // [web:11]
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final onTap;

  const _ContactChip({required this.icon, required this.label,required this.onTap}); // [web:11]

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F7F7),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: const Color(0xFF2F5D3B)),
            const SizedBox(width: 8),
            Text(label,
                style: const TextStyle(fontSize: 14, color: Color(0xFF374151))),
          ],
        ),
      ),
    ); // [web:11]
  }
}
