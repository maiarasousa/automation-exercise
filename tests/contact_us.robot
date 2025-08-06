*** Settings ***
Resource          ../resources/RegisterUserPage.resource
Resource          ../resources/ContactUsPage.resource

Suite Setup    Open the browser
Suite Teardown    Close Browser

Documentation     This is a test suite for contact us page

*** Test Cases ***
Contact us form
    [Tags]    contact_us
    Given access contact us page
    And send the form of contact us
    When verify that the message was sent successfully
    Then valid return to home page
    



