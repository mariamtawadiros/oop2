// void main() {
//   var geo1 = GeometricObject();
//   var geo2 = GeometricObject.withValues('red', true);
//   print(geo1);
//   print(geo2);

//   var tri1 = Triangle();
//   var tri2 = Triangle.withSides(3.0, 5.0, 4.0);
//   print(tri1);
//   print(tri2);
//   print("Triangle Area:${tri2.getArea}");
//   print("Triangle perimeter :${tri2.getPerimeter}");

//   var rect1 = Rectangle();
//   var rect2 = Rectangle.withDetails(3.0, 4.0, "green", true);
//   print(rect1);
//   print(rect2);
//   print("Rectangle Area : ${rect2.getArea()}");
//   print("Rectangle perimeter : ${rect2.getPerimeter()}");
// }

// class GeometricObject {
//   String color;
//   bool filled;

//   GeometricObject() : color = "white", filled = false;

//   GeometricObject.withValues(this.color, this.filled);

//   String toString() {
//     return " GeometricObject:color=$color, filled=$filled";
//   }
// }

// class Triangle extends GeometricObject {
//   double side1;
//   double side2;
//   double side3;

//   Triangle() : side1 = 1.0, side2 = 1.0, side3 = 1.0, super();
//   Triangle.withSides(this.side1, this.side2, this.side3) : super();

//   double getArea(double area) {
//     area = side1 + side2 + side3;
//     return area;
//   }

//   double getPerimeter(double perimeter) {
//     double S = (side1 + side2 + side3) / 2;
//     perimeter = (S * (S - side1) * (S - side2) * (S - side3));
//     return perimeter;
//   }

//   @override
//   String toString() {
//     return "Triangle : side1 =$side1, side2 =$side2 ,side3=$side3";
//   }
// }

// class Rectangle extends GeometricObject {
//   double height;
//   double width;

//   Rectangle() : height = 1.0, width = 1.0, super();
//   Rectangle.withDetails(this.height, this.width, String color, bool filled)
//     : super.withValues(color, filled);

//   double getArea() {
//     return width * height;
//   }

//   double getPerimeter() {
//     return 2 * (width + height);
//   }

//   @override
//   String toString() {
//     return "Rectangle: height=$height ,width=$width";
//   }
// }

// task 2
// void main() {
//   Person person = Person("Mariam", "Minia");
//   print(person.toString());

//   Student student = Student("Andrea", "Minia");
//   student.addCourseGrade("Dart", 95);

//   print(student.toString());
//   student.printGrades();
//   print("Average: ${student.getAverageGrades()}");

//   Teacher teacher = Teacher("Youssef", "Egypt");
//   print(teacher.toString());
//   print("Add Math: ${teacher.addCourse("Math")}");
//   print("Add Math again: ${teacher.addCourse("Math")}");
//   print("Remove Math: ${teacher.removeCourse("Math")}");
//   print("Remove Science: ${teacher.removeCourse("Science")}");
// }

// class Person {
//   String name;
//   String address;
//   Person(this.name, this.address);
//   String toString() {
//     return "the name is $name and address is $address";
//   }
// }

// class Student extends Person {
//   int numcourses = 0;
//   List<String> courses = [];
//   List<int> grades = [];

//   Student(String name, String address) : super(name, address);
//   @override
//   String toString() {
//     return "the student name is $name and the address is $address";
//   }

//   void addCourseGrade(String course, int grade) {
//     courses.add(course);
//     grades.add(grade);
//     numcourses++;
//   }

//   void printGrades() {
//     for (int i = 0; i <= grades.length; i++) {
//       print(grades[i]);
//     }
//   }

//   double getAverageGrades() {
//     int sum = 0;
//     if (grades.isEmpty) return 0;

//     for (int i = 0; i < grades.length; i++) {
//       sum += grades[i];
//     }
//     return sum / grades.length;
//   }
// }

// class Teacher extends Person {
//   int numcourses = 0;
//   List<String> courses = [];

//   Teacher(String name, String address) : super(name, address);
//   @override
//   String toString() {
//     return "the teacher name is$name and the address is $address";
//   }

//   bool addCourse(String course) {
//     if (courses.contains(course)) {
//       return false;
//     } else {
//       courses.add(course);
//       numcourses++;
//       return true;
//     }
//   }

//   bool removeCourse(String course) {
//     if (!courses.contains(course)) {
//       return false;
//     } else {
//       courses.remove(course);
//       numcourses--;
//       return true;
//     }
//   }
// }

// task 3
void main() {
  Rectangle rect = Rectangle(10, 5, 'red');
  print(rect.toString());
  print('Rectangle Area is ${rect.getArea()}');
  print('---------------------------------------');

  Triangle tri = Triangle(8, 4, 'blue');
  print(tri.toString());
  print('triangle area is ${tri.getArea()} ');
  print('----------------------------------------');
}

abstract class Shape {
  String color;
  Shape(this.color);
  double getArea();
  String toString() {
    return "the color is $color ";
  }
}

class Rectangle extends Shape {
  int length;
  int width;
  Rectangle(this.length, this.width, String color) : super(color);

  @override
  double getArea() {
    return (length * width).toDouble();
  }

  @override
  String toString() {
    return ('the width is $width and the length is $length ,color is $color');
  }
}

class Triangle extends Shape {
  int base;
  int height;

  Triangle(this.base, this.height, String color) : super(color);
  @override
  double getArea() {
    return 0.5 * base * height;
  }

  @override
  String toString() {
    return " the base is $base and the height is $height and the color is $color";
  }
}
