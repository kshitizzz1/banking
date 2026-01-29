import 'dart:io';

class Bank {
  String name;
  int accountno;
  double balance;
  int? pin;

  Bank({
    required this.name,
    required this.accountno,
    required this.balance,
    this.pin = 8523,
  });

  void deposit(double? amount) {
    if (amount! <= 0) {
      print("Please enter valid number");
    } else {
      balance += amount;
      print("Hello $name your new balance is $balance");
    }
  }

  void withdraw(double cashout) {
    if (cashout > balance) {
      print("You are broke you dont have that much money");
    } else {
      balance -= cashout;
      print("You withdrawed $cashout");
      print("Your new balance is $balance");
    }
  }

  void view() {
    print("You have Rs$balance");
  }
}

void callbank() {
  Bank b = Bank(name: "Kshitiz", accountno: 100003, balance: 9999);
  stdout.write("Enter your PIN: ");
  int userpin = int.parse(stdin.readLineSync()!);
  if (userpin == b.pin) {
    stdout.write("Successfully logged in\n");
    stdout.write("Enter your name\n");
    String username = stdin.readLineSync()!;
    stdout.write("Enter your accunt number\n");
    int accno = int.parse(stdin.readLineSync()!);
    Bank userdata = Bank(name: username, accountno: accno, balance: 0);
    while (true) {
      print("1.Deposit");
      print("2.Withdraw");
      print("3.View");
      stdout.write("Please choose what you want to do\n");
      int choice = int.parse(stdin.readLineSync()!);
      switch (choice) {
        case 1:
          stdout.write("Enter the amount you want to deposit\n");
          double amount = double.parse(stdin.readLineSync()!);
          userdata.deposit(amount);
          break;

        case 2:
          stdout.write("Enter the amount you want to withdraw\n");
          double cashout = double.parse(stdin.readLineSync()!);

          userdata.withdraw(cashout);
          break;

        case 3:
          userdata.view();
          return;
      }
    }
  } else {
    print("PIN is incorrect");
  }
  stdout.write("Enter your name please");
}
