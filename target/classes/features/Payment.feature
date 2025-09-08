@payment
Feature: Payment Module

  @Negative
  Scenario Outline: Invalid Card Number
    Given user is on Payment Method page
    When user enters invalid card details "<CardNumber>", "<CardHolder>", "<Expiry>", "<CVV>", "<Address>", "<City>", "<Country>"
    Then error message "Card number is invalid" should be displayed on Payment Page

    Examples:
      | CardNumber       | CardHolder | Expiry | CVV | Address            | City      | Country |
      | 5642 7821 1234 4 | AAKASH      | 04/35  | 856 | Patna, Bihar | Bihar | IN - India |