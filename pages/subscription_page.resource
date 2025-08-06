***Settings***
Library    SeleniumLibrary
Library          FakerLibrary 

***Variables***
${INPUT_SUBSCRIBE_EMAIL}    //*[@id="susbscribe_email"]
${SUBSCRIBE_MESSAGE}    //*[@id="footer"]/div[1]/div/div/div[2]/div/h2
${BTN_SUBSCRIBE}    //*[@id="subscribe"]
${SUBSCRIBE_SUCCESS_MESSAGE}    //*[@id="success-subscribe"]/div


***Keywords***
Go to subscription area
    Scroll Element Into View   xpath=${INPUT_SUBSCRIBE_EMAIL}
    Sleep   2s
    Element Should Be Visible   xpath=${SUBSCRIBE_MESSAGE}

Submit subscription form
    ${Email}           FakerLibrary.Email 
    Input Text   xpath=${INPUT_SUBSCRIBE_EMAIL}        ${Email}
    Click Element   xpath=${BTN_SUBSCRIBE}

Verify subscription success message
    Wait Until Element Is Visible   xpath=${SUBSCRIBE_SUCCESS_MESSAGE}