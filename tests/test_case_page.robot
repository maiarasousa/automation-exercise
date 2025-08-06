***Settings***
Resource          ../resources/RegisterUserPage.resource
Resource          ../resources/TestCasePage.resource

Suite Setup    Open the browser
Suite Teardown    Close Browser

Documentation    Test case page

***Test Cases***
Test case page
    [Tags]    test_case_page
    Given access test case page
    When click on test case page
    Then valid navigated to test cases page successfully
