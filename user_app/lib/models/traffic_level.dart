/// Traffic condition used as a multiplier in [FareService.calculateFare].
/// Phase 3 derives this from a DEMO value; a later phase can swap in the
/// Google Maps Distance Matrix "traffic model" instead.
enum TrafficLevel { low, medium, high }

extension TrafficLevelData on TrafficLevel {
  double get multiplier {
    switch (this) {
      case TrafficLevel.low:
        return 1.0;
      case TrafficLevel.medium:
        return 1.2;
      case TrafficLevel.high:
        return 1.5;
    }
  }

  String get label {
    switch (this) {
      case TrafficLevel.low:
        return 'Low traffic';
      case TrafficLevel.medium:
        return 'Medium traffic';
      case TrafficLevel.high:
        return 'High traffic';
    }
  }
}
