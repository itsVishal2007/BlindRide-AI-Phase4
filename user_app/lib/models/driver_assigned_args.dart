import 'driver.dart';
import 'ride_booking.dart';

/// Bundles the confirmed [RideBooking] with the matched [Driver] so both
/// can be passed as a single `extra` value to the Driver Assigned route.
class DriverAssignedArgs {
  const DriverAssignedArgs({required this.booking, required this.driver});

  final RideBooking booking;
  final Driver driver;
}
