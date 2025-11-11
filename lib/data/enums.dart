enum Role { dentist, supplier, lab }

enum RequestStatus {
  requested, // created and awaiting action (bids or lab acceptance)
  accepted, // accepted (supplier chosen or lab accepted)
  inProgress, // lab work/design in progress OR supplier fulfilling
  ready, // ready for pickup/shipping or dentist review
  delivered, // delivered/received
  completed, // closed with rating/payment done
  cancelled, // optionally used by admin/dentist
}

enum RequestType { materials, labwork }

enum LabCaseStage { backlog, pickup, inDesign, ready, delivered }