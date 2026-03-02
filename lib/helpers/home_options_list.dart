import 'package:betopia_hrm/model/home_option_model.dart';
import 'package:flutter/material.dart';

Color ic = Color(0xFF00C3B9);

List<HomeOption> homeOptions = [
  HomeOption(icon: Icon(Icons.edit_calendar_rounded, color: ic,), title: "Leave"),
  HomeOption(icon: Icon(Icons.timer, color: ic,), title: "Attendance"),
  HomeOption(icon: Icon(Icons.wallet, color: ic,), title: "Pay Slip"),
  HomeOption(icon: Icon(Icons.shopping_bag, color: ic,), title: "Employee Visit"),
  HomeOption(icon: Icon(Icons.support, color: ic,), title: "Support"),
  HomeOption(icon: Icon(Icons.health_and_safety_rounded, color: ic,), title: "Benefits"),
  HomeOption(icon: Icon(Icons.speaker_rounded, color: ic,), title: "Announcement"),
  HomeOption(icon: Icon(Icons.add_home_work_rounded, color: ic,), title: "Requisition"),
  HomeOption(icon: Icon(Icons.photo_album, color: ic,), title: "Photo Card"),
  HomeOption(icon: Icon(Icons.crisis_alert, color: Color(0xFFFF5F5F),), title: "SOS"),
];