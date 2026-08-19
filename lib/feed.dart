import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Feedpage extends StatefulWidget {
  const Feedpage({super.key});

  @override
  State<Feedpage> createState() => _FeedpageState();
}

class _DonationRequest {
  final String name;
  final String bloodGroup;
  final String district;
  final String date;
  final String amount;
  final String phone;
  final String statusTime;
  final String hospital;
  final String reason;

  const _DonationRequest({
    required this.name,
    required this.bloodGroup,
    required this.district,
    required this.date,
    required this.amount,
    required this.phone,
    required this.statusTime,
    required this.hospital,
    required this.reason,
  });
}

class _FeedpageState extends State<Feedpage> {
  final List<_DonationRequest> _requests = const [
    _DonationRequest(
      name: 'Shushmita Sen',
      bloodGroup: 'A+',
      district: 'Sylhet',
      date: '5/04/21',
      amount: '2 bag',
      phone: '01727567787',
      statusTime: '7.56PM',
      hospital: 'Ragib Rabeya Medical college, Sylhet',
      reason: 'Baby Delivery',
    ),
    _DonationRequest(
      name: 'Mokbul Khan',
      bloodGroup: 'B+',
      district: 'Sylhet',
      date: '06/05/21',
      amount: '5 bag',
      phone: '01727567787',
      statusTime: '10.00PM',
      hospital: 'Osmani Medical college, Sylhet',
      reason: 'Tumour operation',
    ),
    _DonationRequest(
      name: 'Shimul Khan',
      bloodGroup: 'A-',
      district: 'Barisal',
      date: '5/05/21',
      amount: '1 bag',
      phone: '01727567787',
      statusTime: '8.00PM',
      hospital: 'Sher-e-Bangla Medical College',
      reason: 'Appendix operation',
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
          'Blood Requests',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w300,
            fontSize: 22,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.white),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: _requests.length,
          itemBuilder: (context, index) {
            final request = _requests[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Container(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.name,
                      style: const TextStyle(
                        color: Colors.redAccent,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.redAccent, Colors.red.shade300],
                        ),
                      ),
                      child: const Text(
                        'Request For',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w300,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Card(
                          child: SizedBox(
                            width: 85,
                            height: 90,
                            child: Center(
                              child: Text(
                                request.bloodGroup,
                                style: const TextStyle(
                                  color: Colors.redAccent,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.location_on,
                                      color: Colors.black54, size: 17),
                                  const SizedBox(width: 5),
                                  Text(
                                    request.district,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.black54,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  const Icon(Icons.calendar_today,
                                      color: Colors.black54, size: 17),
                                  const SizedBox(width: 5),
                                  Text(
                                    request.date,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.black54,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  const Icon(Icons.bloodtype,
                                      color: Colors.black54, size: 17),
                                  const SizedBox(width: 5),
                                  Text(
                                    request.amount,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.black54,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  const Icon(Icons.phone,
                                      color: Colors.black54, size: 17),
                                  const SizedBox(width: 5),
                                  Text(
                                    request.phone,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.black54,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      elevation: 3,
                                      backgroundColor: Colors.white,
                                    ),
                                    onPressed: () =>
                                        _launchPhone(request.phone),
                                    child: const Icon(Icons.phone_forwarded,
                                        size: 30, color: Colors.redAccent),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text('Status Time : ${request.statusTime}'),
                    const SizedBox(height: 4),
                    Text(request.hospital),
                    const SizedBox(height: 4),
                    Text(request.reason),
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
