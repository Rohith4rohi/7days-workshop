# 1. Factorial
def factorial(n):
    fact = 1
    for i in range(1, n+1):
        fact *= i
    return fact

print(factorial(5))


# 2. Prime Number Check
def is_prime(n):
    if n <= 1:
        return False

    for i in range(2, n):
        if n % i == 0:
            return False

    return True

print(is_prime(7))


# 3. Sum of Numbers
def sum_numbers(a, b):
    return a + b

print(sum_numbers(10, 20))


# 4. Reverse String
def reverse_string(s):
    return s[::-1]

print(reverse_string("Python"))


# 5. Fibonacci
def fibonacci(n):
    a, b = 0, 1

    for i in range(n):
        print(a, end=" ")
        a, b = b, a+b

fibonacci(5)


# 6. Student Class
class Student:

    def __init__(self, name, age):
        self.name = name
        self.age = age

    def display(self):
        print(self.name, self.age)

s = Student("Rohith", 21)
s.display()


# 7. BankAccount Class
class BankAccount:

    def __init__(self, balance):
        self.balance = balance

    def deposit(self, amount):
        self.balance += amount

    def show_balance(self):
        print(self.balance)

b = BankAccount(1000)
b.deposit(500)
b.show_balance()


# 8. Employee Class
class Employee:

    def __init__(self, name, salary):
        self.name = name
        self.salary = salary

    def display(self):
        print(self.name, self.salary)


# 9. Inheritance Example
class Person:
    def speak(self):
        print("Speaking")

class Student(Person):
    pass

s = Student()
s.speak()


# 10. Area of Circle
def area(radius):
    return 3.14 * radius * radius

print(area(5))