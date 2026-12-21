import 'package:balancika_demo/Featured/ECommerce/screens/main_shell.dart';
import 'package:material_ui/material_ui.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  int _selected = 0;

  final List<Map<String, dynamic>> methods = [
    {
      'title': 'Cash',
      'subtitle': 'Pay on delivery or pickup',
      'icon': Icons.payments_outlined,
      'badge': 'Instant',
      'qrImage': null,
    },
    {
      'title': 'ABA Bank',
      'subtitle': 'ABA PAY or KHQR scan',
      'icon': Icons.account_balance,
      'badge': null,
      'qrImage': 'assets/images/QR ABA.jpg',
      'bankCode': 'ABA',
    },
    {
      'title': 'ACLEDA Bank',
      'subtitle': 'ACLEDA Mobile or KHQR',
      'icon': Icons.qr_code_2,
      'badge': null,
      'qrImage': 'assets/images/QR.jpg',
      'bankCode': 'ACLEDA',
    },
  ];

  void _navigateBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainShell()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: _navigateBack,
                  ),
                  const Expanded(
                    child: Text(
                      'Payment method',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      'Your Payment Method',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),

                    ...List.generate(methods.length, (i) => _buildOption(i)),
                    const SizedBox(height: 16),

                    if (_selected != 0) ...[
                      _buildQrCodeCard(methods[_selected]),
                      const SizedBox(height: 16),
                    ] else ...[
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFDEBDD),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.info_outline,
                              size: 18,
                              color: Color(0xFFE04A1F),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Exact change is appreciated. You can pay in USD or Cambodian Riel when your order arrives.',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFF7A5C48),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ],
                ),
              ),
            ),
            // Bottom button
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE04A1F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26),
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Payment method updated successfully'),
                      ),
                    );
                    _navigateBack();
                  },
                  child: const Text(
                    'Confirm payment method',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(int index) {
    final m = methods[index];
    final selected = _selected == index;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: () => setState(() => _selected = index),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFFDEBDD) : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? const Color(0xFFE04A1F) : Colors.grey.shade200,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFF6E3D3),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  m['icon'] as IconData,
                  size: 22,
                  color: const Color(0xFF7A5C48),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          m['title'] as String,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        if (m['badge'] != null) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE3F2E9),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              m['badge'] as String,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF3E9B6B),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      m['subtitle'] as String,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              if (selected)
                const Icon(Icons.check_circle, color: Color(0xFFE04A1F)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQrCodeCard(Map<String, dynamic> method) {
    final String title = method['title'] as String;
    final String bankCode = (method['bankCode'] as String?) ?? 'Bank';
    final String primaryImage =
        (method['qrImage'] as String?) ?? 'assets/images/QR.jpg';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE04A1F).withValues(alpha: 0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.qr_code_scanner_rounded,
                color: Color(0xFFE04A1F),
                size: 22,
              ),
              const SizedBox(width: 8),
              Text(
                '$title KHQR Scan',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2B1A0E),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Balancika Demo · $bankCode Merchant Account',
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Image.asset(
                primaryImage,
                width: 400,
                height: 400,
                fit: BoxFit.contain,
                // errorBuilder: (context, error, stackTrace) {
                //   return Image.asset(
                //     'assets/images/QR.jpg',
                //     width: 200,
                //     height: 200,
                //     fit: BoxFit.contain,
                //     errorBuilder: (context, error, stackTrace) {
                //       return Container(
                //         width: 200,
                //         height: 200,
                //         color: Colors.grey.shade100,
                //         alignment: Alignment.center,
                //         child: Column(
                //           mainAxisAlignment: MainAxisAlignment.center,
                //           children: [
                //             const Icon(
                //               Icons.qr_code_2,
                //               size: 64,
                //               color: Colors.grey,
                //             ),
                //             const SizedBox(height: 8),
                //             Text(
                //               '$title QR Code',
                //               style: const TextStyle(
                //                 fontSize: 12,
                //                 color: Colors.grey,
                //               ),
                //             ),
                //           ],
                //         ),
                //       );
                //     },
                //   );
                // },
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_outline, size: 14, color: Color(0xFF3E9B6B)),
              SizedBox(width: 4),
              Text(
                'Secured by NBC KHQR Standard',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF3E9B6B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Open your $bankCode app to scan and pay.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11.5, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
