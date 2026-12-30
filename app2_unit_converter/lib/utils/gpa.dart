import '../models/course.dart';

int totalUnits(List<Course> courses) =>
    courses.fold(0, (sum, course) => sum + course.units);

double calculateGpa(List<Course> courses) {
  final units = totalUnits(courses);
  if (units == 0) return 0;
  final points = courses.fold(0, (sum, course) => sum + course.qualityPoints);
  return points / units;
}
