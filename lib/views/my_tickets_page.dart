import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aplikasi_tiket_event/routes/app_routes.dart';

class MyTicketsPage extends StatelessWidget {
  const MyTicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tiket Saya',
        style: TextStyle(
          color: Colors.white,
        ),
      ),
        backgroundColor: const Color(0xFF6A11CB),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.offAllNamed(AppRoutes.home),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildTicketCard(
            eventName: 'Jazz Under The Stars',
            date: '10 Nov 2025',
            time: '19:00 WIB',
            location: 'Jakarta Convention Center',
            ticketType: 'VIP',
            ticketCode: 'VIP-JS-001',
            color: const Color(0xFF6A11CB),
          ),
          _buildTicketCard(
            eventName: 'Indie Music Festival',
            date: '12 Nov 2025',
            time: '18:00 WIB',
            location: 'GBK Senayan',
            ticketType: 'Regular',
            ticketCode: 'REG-IMF-245',
            color: const Color(0xFFFF6B6B),
          ),
          _buildTicketCard(
            eventName: 'Tech Summit 2025',
            date: '15 Nov 2025',
            time: '09:00 WIB',
            location: 'Bali Convention Center',
            ticketType: 'VIP',
            ticketCode: 'VIP-TS-089',
            color: const Color(0xFF4ECDC4),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketCard({
    required String eventName,
    required String date,
    required String time,
    required String location,
    required String ticketType,
    required String ticketCode,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    eventName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    ticketType,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          _buildInfoItem(Icons.calendar_today, 'Tanggal', date),
                          const SizedBox(height: 16),
                          _buildInfoItem(Icons.access_time, 'Waktu', time),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        children: [
                          _buildInfoItem(Icons.location_on, 'Lokasi', location),
                          const SizedBox(height: 16),
                          _buildInfoItem(
                              Icons.confirmation_number, 'Kode', ticketCode),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // QR Code Placeholder
                Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.qr_code,
                        size: 100,
                        color: Colors.grey.shade400,
                      ),
                      Text(
                        'QR Code',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Tunjukkan QR code ini di pintu masuk',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF6A11CB), size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}