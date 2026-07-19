@ignore
Feature: Reusable login

  Scenario: do login
    Given url baseUrl
    And path 'users/1'
    When method get
    Then status 200
    * def authToken = 'fake-token-' + response.id