***Settings***
Library    SeleniumLibrary

Resource    ../pages/subscription_page.resource

Documentation    This is a test suite for subscription home page

***Variables***

${EMAIL}        Email

***Keywords***

Scroll to the subscription
    Go to subscription area

Fill my email and click button
    Submit subscription form

Validate the subscription message
    Verify subscription success message