class Animal(){
  String sex;
  int age;

// Constructor
  Animal(this.sex, this.age);

  void info(){
    print("jenis kelamin hewan adalah $sex");
    print("umur hewan adalah $age tahun");
  }

  void main() {
    Animal animal = Animal("Male", 2);
    animal.info();
  }
}