Feature: Login

  @loginPositive
  Scenario: Successful login
    Given User launches Chrome browser
    When User opens ilcarro HomePage
    And User clicks on Login link
    And User enters correct data
    And User clicks ok Yalla button
    Then User verifies Success message is displayed
    And User closes browser

    @wrongPassword
    Scenario Outline: Login with correct email and wrong password
      Given User launches Chrome browser
      When User opens ilcarro HomePage
      And User clicks on Login link
      And User enters correct email and wrong password
      | email   | password   |
      | <email> | <password> |
      And User clicks ok Yalla button
      Then User verifies Error message is displayed
      And User closes browser
      Examples:
        | email                 | password  |
        | example.user@mail.com | Exampleq1 |
        | example.user@mail.com | Example@2 |
        | example.user@mail.com | EXAMPLE@1 |
        | example.user@mail.com | example@1 |