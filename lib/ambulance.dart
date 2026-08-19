import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Ambulance extends StatefulWidget {
  const Ambulance({super.key});

  @override
  State<Ambulance> createState() => _AmbulanceState();
}

class _AmbulanceEntry {
  final String name;
  final String district;
  final String phone;

  const _AmbulanceEntry({
    required this.name,
    required this.district,
    required this.phone,
  });
}

class _AmbulanceState extends State<Ambulance> {
  final List<_AmbulanceEntry> _ambulances = const [
    _AmbulanceEntry(
      name: 'Sherpur Ambulance Service',
      district: 'Sherpur',
      phone: '01727567787',
    ),
    _AmbulanceEntry(
      name: 'Freedom Ambulance Service',
      district: 'Chitagong',
      phone: '01727567787',
    ),
    _AmbulanceEntry(
      name: 'Barisal Ambulance Service',
      district: 'Barisal',
      phone: '017884532189',
    ),
    _AmbulanceEntry(
      name: 'Army Kushtia Ambulance Service',
      district: 'Kushtia',
      phone: '017884532189',
    ),
    _AmbulanceEntry(
      name: 'Nakla Ambulance Service',
      district: 'Sherpur',
      phone: '017884532189',
    ),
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
          'Select District',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w300,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          physics: const BouncingScrollPhysics(),
          children: _ambulances.map((ambulance) {
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.account_circle,
                        color: Colors.redAccent, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ambulance.name,
                            style: const TextStyle(
                              color: Colors.redAccent,
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.location_on,
                                  color: Colors.black87, size: 20),
                              const SizedBox(width: 8),
                              Text(
                                ambulance.district,
                                style: const TextStyle(
                                  color: Colors.black87,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.phone,
                                  color: Colors.black87, size: 20),
                              const SizedBox(width: 8),
                              Text(
                                ambulance.phone,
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
                            onPressed: () => _launchPhone(ambulance.phone),
                            child: const Icon(Icons.phone_forwarded,
                                size: 22, color: Colors.redAccent),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
