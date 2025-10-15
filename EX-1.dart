enum Skill { FLUTTER, DART, OTHER }

class Address {
  final String street;
  final String city;
  final int zipCode;

  const Address(this.street, this.city, this.zipCode);

  @override
  String toString() => '$street, $city, $zipCode';
}

class Employee {
  final String _name;
  final double _baseSalary;
  final Address _address;
  final List <Skill> _skills;
  final int _yearsOfExperience;

  Employee(this._name, this._baseSalary, this._address, this._skills, this._yearsOfExperience);

  Employee.mobileDeveloper(String name, double baseSalary, Address _address, int yearsOfExperience)
    : this(name, baseSalary, _address, [Skill.FLUTTER, Skill.DART], yearsOfExperience);
  
  String get name => _name;
  double get baseSalary => _baseSalary;
  Address get address => _address;
  List <Skill> get skills => _skills;
  int get yearsOfExperience => _yearsOfExperience;

  void printDetails() {
    print('--- Employee Details ---');
    print('Name: $_name');
    print('Base Salary: \$${_baseSalary.toStringAsFixed(2)}');
    print('Years of Experience: $_yearsOfExperience');
    print('Skills: ${_skills.map((s) => s.name).join(', ')}');
    print('Address: $_address');
    print('Total Computed Salary: \$${computeSalary().toStringAsFixed(2)}');
  }

  double computeSalary(){
    double totalSalary = _baseSalary;

    totalSalary += _yearsOfExperience * 2000;

    for (var s in skills) {
      switch(s) {
        case Skill.FLUTTER:
          totalSalary += 5000;
          break;
        case Skill.DART:
          totalSalary += 3000;
          break;
        case Skill.OTHER:
          totalSalary += 1000;
          break;
      }
    }
    return totalSalary; 
  }
}

void main() {
  var address1 = Address('123 Main St', 'Phnom Penh', 12000);
  var address2 = Address('456 Riverside Rd', 'Siem Reap', 13000);
  var address3 = Address('789 Central Ave', 'Battambang', 14000);

  var emp1 = Employee('Sokea', 40000, address1, [Skill.FLUTTER, Skill.OTHER], 3);
  var emp2 = Employee('Ronan', 45000, address2, [Skill.DART], 5);

  var emp3 = Employee.mobileDeveloper('Alex', 40000, address3, 4);

  emp1.printDetails();
  emp2.printDetails();
  emp3.printDetails();
}