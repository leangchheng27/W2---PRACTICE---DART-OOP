class BankAccount {
    // TODO
    String accountNumber;
    String accountName;
    double balanceAmount;

    BankAccount(this.accountNumber, this.accountName, this.balanceAmount);

    double balance() => balanceAmount;

    void withdraw(double amount) {
      if (amount <= 0) throw Exception("Withdrawal amount must be greater than 0");
      
      balanceAmount -= amount;
      
      if (balanceAmount < 0) {
        throw Exception("Insufficient balance for withdrawal");
      }
    }

    void credit(double amount) {
      if (amount <= 0) throw Exception("Credit amount must be greater than 0");
      balanceAmount += amount;
    }
}

class Bank {
    // TODO
    String bankName;
    String branch;
    List <BankAccount> accounts = [];

    Bank({required this.bankName, this.branch = "Main Branch"});

    BankAccount createAccount(int accountId, String accountOwner) {
      String accountNumber = accountId.toString();

      // Check uniqueness
      for (var acc in accounts) {
        if (acc.accountNumber == accountNumber) {
          throw Exception("Account ID already exists!");
        }
      }

      // Create new account
      BankAccount newAccount = BankAccount(accountNumber, accountOwner, 0.0);

      // Add to bank list
      accounts.add(newAccount);

      return newAccount;
    }
}
 
void main() {

  Bank myBank = Bank(bankName: "CADT Bank");
  BankAccount ronanAccount = myBank.createAccount(100, 'Ronan');

  print(ronanAccount.balance()); // Balance: $0
  ronanAccount.credit(100);
  print(ronanAccount.balance()); // Balance: $100
  ronanAccount.withdraw(50);
  print(ronanAccount.balance()); // Balance: $50

  try {
    ronanAccount.withdraw(75); // This will throw an exception
  } catch (e) {
    print(e); // Output: Insufficient balance for withdrawal!
  }

  try {
    myBank.createAccount(100, 'Honlgy'); // This will throw an exception
  } catch (e) {
    print(e); // Output: Account with ID 100 already exists!
  }
}
