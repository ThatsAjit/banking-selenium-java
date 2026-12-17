@accounts
Feature: Account opening, currency and transaction history
  As a customer
  I want my new accounts, their currency and my transaction history shown correctly
  So that I can trust what the bank tells me

  Scenario: An account opened in Pound shows that currency when the customer logs in
    Given I am logged in as the bank manager
    And I add a customer "Test" "User" with post code "E12345"
    And I open a "Pound" account for "Test User"
    When I go to the home page
    And I log in as customer "Test User"
    Then my accounts are "1016"
    And the currency is "Pound"
    And the balance is 0

  Scenario: The customers list shows the newly opened account against the customer
    Given I am logged in as the bank manager
    And I add a customer "Test" "User" with post code "E12345"
    And I open a "Rupee" account for "Test User"
    When I open the customers list
    Then the customers list includes:
      | Test | User | E12345 | 1016 |

  Scenario: Clicking the date header lists the newest transaction first
    Given I am logged in as customer "Harry Potter"
    And I deposit 100
    And I deposit 200
    And I open the transactions list
    And the transactions list has 2 rows
    When I sort the transactions by date
    Then transaction 1 is a "Credit" of 200
    And transaction 2 is a "Credit" of 100

  Scenario: Going back from the transactions list keeps the balance
    Given I am logged in as customer "Harry Potter"
    And I deposit 150
    And I open the transactions list
    When I go back from the transactions list
    Then I am on the account page
    And the balance is 150

  Scenario: The Home button on the account page returns to the landing page
    Given I am logged in as customer "Ron Weasly"
    When I go home from the account page
    Then I am on the landing page
