import 'package:flutter/material.dart';
import 'package:sms/app_manager/my_appbar.dart';
import 'package:sms/core/base/baseController.dart';
import 'package:sms/core/value/dimension.dart';
import 'package:sms/screens/dashboard/widgets/event_card.dart';
import 'package:sms/screens/events/events_controller.dart';

class EventsView extends BasePage<EventsController> {
  const EventsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(title: 'Events'),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppPaddings.all(16),
          child: Column(
            children: [
              ...controller.events.map((event) => EventCard(event: event)),
            ],
          ),
        ),
      ),
    );
  }
}
