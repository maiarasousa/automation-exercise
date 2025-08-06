*** Settings ***
Resource          ../pages/login_page.resource
Library           SeleniumLibrary

Documentation    This is a test suite for logout user page

*** Keywords ***
Click on the logout button
    Log out

Valid that the user was logged out
    User should be logged out