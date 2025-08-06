***Settings***
Library    SeleniumLibrary

***Variables***
${MENU_HOME}        //*[@id="header"]/div/div/div/div[2]/div
${BTN_CONTACT_US}       //*[@id="header"]/div/div/div/div[2]/div/ul/li[8]/a
${BTN_SIGNUP_LOGIN}     //*[@id="header"]/div/div/div/div[2]/div/ul/li[4]/a
${BTN_TEST_CASES}      //*[@id="header"]/div/div/div/div[2]/div/ul/li[5]/a
${BTN_PRODUCTS}        //*[@id="header"]/div/div/div/div[2]/div/ul/li[2]/a
${INPUT_SUBSCRIPTION_EMAIL}    //*[@id="susbscribe_email"]
${BTN_SUBSCRIBE_EMAIL}        //*[@id="subscribe"]

***Keywords***
Menu home is visible
    Element Should Be Visible      xpath=${MENU_HOME}

Click on contact us
    Element Should Be Visible      xpath=${BTN_CONTACT_US}
    Click Element                 xpath=${BTN_CONTACT_US}

Click on test case
    Element Should Be Visible      xpath=${BTN_TEST_CASES}
    Click Element                 xpath=${BTN_TEST_CASES}


