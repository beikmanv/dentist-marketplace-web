import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

enum LangCode {
  @JsonValue('en')
  en,
  @JsonValue('tr')
  tr,
}

enum UserRole {
  @JsonValue('dentist')
  dentist,
  @JsonValue('supplier')
  supplier,
  @JsonValue('lab')
  lab,
}

enum MaterialsStatus {
  @JsonValue("requested")
  requested,
  @JsonValue("accepted")
  accepted,
  @JsonValue("in_progress")
  inProgress,
  @JsonValue("ready")
  ready,
  @JsonValue("delivered")
  delivered,
  @JsonValue("completed")
  completed,
  @JsonValue("cancelled")
  cancelled,
}

enum LabworkStatus {
  @JsonValue("requested")
  requested,
  @JsonValue("rejected")
  rejected,
  @JsonValue("backlog")
  backlog,
  @JsonValue("pickup")
  pickup,
  @JsonValue("in_design")
  inDesign,
  @JsonValue("ready")
  ready,
  @JsonValue("delivered")
  delivered,
}

enum BidStatus {
  @JsonValue("pending")
  pending,
  @JsonValue("accepted")
  accepted,
  @JsonValue("rejected")
  rejected,
}

enum MessageStatus {
  @JsonValue("sent")
  sent,
  @JsonValue("received")
  received,
  @JsonValue("read")
  read,
}

enum RequestKind {
  @JsonValue("labwork")
  labwork,
  @JsonValue("materials")
  materials
}