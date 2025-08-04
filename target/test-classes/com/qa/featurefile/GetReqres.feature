Feature: This file contains the request of GET Method for reqres

  Background: 
    * url 'https://reqres.in/api'
    * header Accept = 'application/json'
    * def getResBodyPath = karate.properties['user.dir']
    * def ResposeBody = getResBodyPath+'/src/test/java/configFiles/GetResponseBody.json'

  #Sample steps
  Scenario: Get user details for Valid userId ex1
    Given url 'https://reqres.in/api/users?page=2'
    When method GET
    Then status 200
    * print response
    * print responseTime
    * print responseHeaders
    * print responseCookies
    * def actualEmail = response.data[0].email
    * def expectedEmail = 'michael.lawson@reqres.in'
    And match actualEmail == expectedEmail
    #* print actualEmail
    * karate.log('Actual Email is:', actualEmail)

  #With background
  Scenario: Get user details for Valid userId ex2
    Given path '/users?page=2'
    #* def keyName = 'x-api-key'
    #* def keyValue = 'reqres-free-v1'
    #And header keyName = keyValue
    And header x-api-key = 'reqres-free-v1'
    When method GET
    Then status 200
    * print response

  #With path, parameters
  Scenario: Get user details for Valid userId ex3
    Given path '/users'
    And param page = 2
    When method GET
    Then status 200
    And match response == ResposeBody
    * print response
    
    
    
    
    
#Scenario: Get user details for Invalid userId
#Scenario: Get user details for Empty userId
#Scenario: Get user details for Invalid Token
#Scenario: Get user details for Invalid Endpoint
#Scenario: Get user details for Invalid Method
#Scenario: Get user details for Invalid Header
