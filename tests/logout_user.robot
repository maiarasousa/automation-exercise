*** Settings ***
Resource          ../resources/LoginUserPage.resource
Resource          ../resources/RegisterUserPage.resource
Resource          ../resources/LogoutUser.resource

Suite Setup    Open the browser
Suite Teardown    Close Browser

Documentation     This is a test suite for logging out a user

*** Test Cases ***
Logout user
    [Tags]    logout
    Given on the login page
    And fill the form with email and password
    When valid that the user was logged in
    And click on the logout button
    Then valid that the user was logged out