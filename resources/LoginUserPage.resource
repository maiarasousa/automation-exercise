*** Settings ***
Resource          ../pages/login_page.resource

Library           SeleniumLibrary

Documentation     This is a test suite for logging in a user  

*** Keywords ***

On the login page
    Login page 

Send the form with email and password
    Fill the form with email and password

Valid that the user was logged in
    Message login successfully

Send the form with invalid email and password
    Fill the form with invalid email and password

Valid that the user was not logged in
    Sleep    2
    Message login failed
