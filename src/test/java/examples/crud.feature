Feature: All CRUD operations

  Background:
    # Given url 'https://jsonplaceholder.typicode.com'
    Given url baseUrl

  @smoke @regression
  Scenario: GET - validate response schema loosely
    Given path 'posts/1'
    When method get
    Then status 200
    And match response == { id: '#number', title: '#string', body: '#string', userId: '#number' }
  
  @regression
  Scenario: GET - read a single post
    Given path 'posts/1'
    When method get
    Then status 200
    And match response.id == 1

  Scenario: POST - create a new post
    Given path 'posts'
    And request { title: 'new post', body: 'content here', userId: 1 }
    When method post
    Then status 201
    And match response.title == 'new post'

  Scenario: PUT - fully replace a post
    Given path 'posts/1'
    And request { id: 1, title: 'updated title', body: 'updated body', userId: 1 }
    When method put
    Then status 200
    And match response.title == 'updated title'

  Scenario: PATCH - partially update a post
    Given path 'posts/1'
    And request { title: 'only title changed' }
    When method patch
    Then status 200
    And match response.title == 'only title changed'

  Scenario: DELETE - remove a post
    Given path 'posts/1'
    When method delete
    Then status 200