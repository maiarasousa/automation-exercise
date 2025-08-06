*** Settings ***
Resource          ../pages/home_page.resource
Resource          ../pages/contact_us_page.resource

Library           SeleniumLibrary

Documentation     This is a test suite for contact us page

*** Keywords ***
Access contact us page
    Menu home is visible
    Click on contact us

Send the form of contact us
    Fill the form contact us

Verify that the message was sent successfully
    Message should be sent successfully

Valid return to home page
    Return to home
    Menu home is visible
