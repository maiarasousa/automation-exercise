*** Settings ***
Variables       ../env/dev.py
Library           SeleniumLibrary
Resource          ../pages/signup_page.resource

Documentation     This is a test suite for registering a user

***Variables***
${BROWSER}    Chrome

*** Keywords ***

Open the browser
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Run Keyword If    '${HEADLESS}'=='True'     Call Method    ${options}    add_argument    --headless
    Call Method    ${options}    add_argument    --disable-gpu
    Run Keyword If    '${URL}' == '' or '${URL}' == 'None'    Set Suite Variable    ${URL}    ${URL}
    Log To Console    Getting the URL: ${URL}
    Open Browser    ${URL}    ${BROWSER}    options=${options}
    Maximize Browser Window

On the registration page
    Should be on registration page

Fill the form with valid data
    Register new user with valid data

Valid that the user was registered
    Account should be created

Fill the form with email already registered
    Submit form with duplicate email

Valid message of the email adress already exist
    Should see email already exists alert
