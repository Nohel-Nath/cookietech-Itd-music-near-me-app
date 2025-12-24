enum ParkingType {
  driveway(
    name: 'Driveway',
    description: 'A private outdoor space, typically part of a home or small building.',
  ),
  garage(
    name: 'Garage',
    description: 'An enclosed, indoor parking area—could be private or shared.',
  ),
  lot(
    name: 'Lot',
    description: 'An open parking area (may be paved or unpaved), usually for multiple cars.',
  ),
  covered(
    name: 'Covered',
    description: 'Any parking spot with a roof or overhead cover',
  ),
  uncovered(
    name: 'Uncovered',
    description: 'Open-air parking, no roof or cover; exposed to the elements.',
  );

  final String name;
  final String description;

  const ParkingType({
    required this.name,
    required this.description,
  });
}
