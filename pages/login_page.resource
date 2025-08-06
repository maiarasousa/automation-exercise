***Settings***
Library    SeleniumLibrary
Library           FakerLibrary       locale=en_US

***Variables***
${BTN_LOGIN_SIGNUP}    //*[@id="header"]/div/div/div/div[2]/div/ul/li[4]/a
${LOGIN_PAGE}       //h2[contains(text(), 'Login to your account')]
${INPUT_EMAIL}          //*[@data-qa="login-email"]
${INPUT_PASSWORD}    //*[@data-qa="login-password"]
${BTN_LOGIN}    //*[@data-qa="login-button"]
${MESSAGE_LOGIN_SUCCESS}    //*[@id="header"]/div/div/div/div[2]/div/ul/li[10]/a[contains(text(), 'Logged in as')]
${MESSAGE_LOGIN_FAILED}    //*[contains(text(),'Your email or password is incorrect!')]
${BTN_LOGOUT}    //*[@id="header"]/div/div/div/div[2]/div/ul/li[4]/a
${MESSAGE_RETURN_LOGIN_PAGE}  //h2[contains(text(), 'Login to your account')]

***Keywords***
Login page 
    Click Element    xpath=${BTN_LOGIN_SIGNUP}
    Element Should Be Visible    xpath=${LOGIN_PAGE}

Fill the form with email and password
    Input Text        xpath=${INPUT_EMAIL}             marianasilva@gmail.com
    Input Password    xpath=${INPUT_PASSWORD}       testes123456
    Click Button      xpath=${BTN_LOGIN}

Message login successfully
    Wait Until Element Is Visible    xpath=${MESSAGE_LOGIN_SUCCESS}

Fill the form with invalid email and password
    Input Text        xpath=${INPUT_EMAIL}          marianasilva@gmail.com  
    Input Password    xpath=${INPUT_PASSWORD}       invalidpassword   
    Click Button      xpath=${BTN_LOGIN}

Message login failed
    Element Should Be Visible        xpath=${MESSAGE_LOGIN_FAILED}
    Sleep    2

Log out
    Click Element               ${BTN_LOGOUT}

User should be logged out
    Element Should Be Visible    ${MESSAGE_RETURN_LOGIN_PAGE}