Feature: This file contains the request of POST Method for reqres

  Background: 
    * url 'https://reqres.in/api'
    * header x-api-key = 'reqres-free-v1'
    * header Accept = 'application/json'
    * def reqBody = read("RequestBody1.json")
    * def expectedOutput = read("ResponseBody1.json")

  #Simple POST request
  Scenario: Verify Create user with valid Payload ex1
    Given url 'https://reqres.in/api/users'
    And request {"name": "Pratik","job": "Tester"}
    When method post
    Then status 201
    * print response

  #POST request with background
  Scenario: Verify Create user with valid Payload ex2
    Given path '/users'
    And request reqBody
    When method post
    Then status 201
    * print response

  #POST request with Assertions
  Scenario: Verify Create user with valid Payload ex3
    Given path '/users'
    And request reqBody
    When method post
    Then status 201
    * print response
    * match response.name == reqBody.name
    * match response.job == reqBody.job

  #POST request with Read response from file
  Scenario: Verify Create user with valid Payload ex4
    Given path '/users'
    And request reqBody
    When method post
    Then status 201
    And match response == expectedOutput
    And match $ == expectedOutput
    * print response
