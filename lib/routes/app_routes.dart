import 'package:get/get.dart';
import 'package:aplikasi_tiket_event/views/onboarding_page.dart';
import 'package:aplikasi_tiket_event/views/home_page.dart';
import 'package:aplikasi_tiket_event/views/event_detail_page.dart';
import 'package:aplikasi_tiket_event/views/ticket_selection_page.dart';
import 'package:aplikasi_tiket_event/views/my_tickets_page.dart';

class AppRoutes {
  static const String onboarding = '/';
  static const String home = '/home';
  static const String eventDetail = '/event-detail';
  static const String ticketSelection = '/ticket-selection';
  static const String myTickets = '/my-tickets';

  static List<GetPage> routes = [
    GetPage(
      name: onboarding,
      page: () => const OnboardingPage(),
    ),
    GetPage(
      name: home,
      page: () => const HomePage(),
    ),
    GetPage(
      name: eventDetail,
      page: () => const EventDetailPage(),
    ),
    GetPage(
      name: ticketSelection,
      page: () => TicketSelectionPage(),
    ),
    GetPage(
      name: myTickets,
      page: () => const MyTicketsPage(),
    ),
  ];
}