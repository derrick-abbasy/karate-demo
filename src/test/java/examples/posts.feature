Feature: Post creation

  Background:
    * def loginResult = call read('common/login.feature')
    * def authToken = loginResult.authToken

  Scenario Outline: Create multiple posts
    # Given url 'https://jsonplaceholder.typicode.com'
    Given url baseUrl
    And path 'posts'
    And header Authorization = 'Bearer ' + authToken
    And request { title: '<title>', body: '<body>', userId: <userId> }
    When method post
    Then status 201
    And match response.title == '<title>'
    And match response.userId == <userId>

    Examples:
      | title       | body           | userId |
      | first post  | hello world    | 1      |
      | second post | testing karate | 2      |
      | third post  | api automation | 3      |