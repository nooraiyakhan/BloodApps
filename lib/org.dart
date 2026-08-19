import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Orgpage extends StatefulWidget {
  const Orgpage({super.key});

  @override
  State<Orgpage> createState() => _OrgpageState();
}

class _BloodBank {
  final String name;
  final String district;
  final String phone;

  const _BloodBank({
    required this.name,
    required this.district,
    required this.phone,
  });
}

class _OrgpageState extends State<Orgpage> {
  final List<_BloodBank> _banks = const [
    _BloodBank(
        name: 'Blood Bank of Nakla',
        district: 'Sherpur',
        phone: '017884532189'),
    _BloodBank(
        name: 'Freedom Blood Bank',
        district: 'Chitagong',
        phone: '017884532189'),
    _BloodBank(
        name: 'Barisal Blood Donor Club',
        district: 'Barisal',
        phone: '017884532189'),
    _BloodBank(
        name: 'Blood Donate Army Kushtia',
        district: 'Kushtia',
        phone: '017884532189'),
  ];

  Future<void> _launchPhone(String phoneNumber) async {
    final Uri url = Uri(scheme: 'tel', path: phoneNumber);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $phoneNumber');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        title: const Text(
          'Blood Banks',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w300,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.white),
          )
        ],
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: _banks.length,
          itemBuilder: (context, index) {
            final bank = _banks[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.account_circle,
                            color: Colors.redAccent),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            bank.name,
                            style: const TextStyle(
                              color: Colors.redAccent,
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            color: Colors.black87, size: 20),
                        const SizedBox(width: 10),
                        Text(
                          bank.district,
                          style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 17,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(Icons.phone,
                            color: Colors.black87, size: 20),
                        const SizedBox(width: 10),
                        Text(
                          bank.phone,
                          style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 17,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 5,
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.redAccent,
                      ),
                      onPressed: () => _launchPhone(bank.phone),
                      child: const Icon(Icons.phone_forwarded,
                          size: 22, color: Colors.redAccent),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
