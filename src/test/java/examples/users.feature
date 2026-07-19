Feature: User API basics

  Background:
    # Given url 'https://jsonplaceholder.typicode.com'
    Given url baseUrl


  Scenario: Get user by ID
    Given path 'users/1'
    When method get
    Then status 200
    And match response.name == '#string'
    And match response.id == 1

  Scenario: Create a new post
    Given path 'posts'
    And request { title: 'foo', body: 'bar', userId: 1 }
    When method post
    Then status 201
    And match response.title == 'foo'
    And match response.userId == 1
    And match response == { id: '#number', title: 'foo', body: 'bar', userId: 1 }

  # Scenario: Create a new post
  #   Given url 'https://jsonplaceholder.typicode.com'
  #   And path 'posts'
  #   And request { title: 'foo', body: 'bar', userId: 1 }
  #   When method post
  #   Then status 201
  #   And print 'response body:', response
  #   And match response.title == 'foo'