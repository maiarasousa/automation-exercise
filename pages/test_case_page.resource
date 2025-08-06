***Settings***
Library    SeleniumLibrary

***Variables***
${BTN_TEST_CASE}   //*[@id="header"]/div/div/div/div[2]/div/ul/li[5]/a
${TEST_CASE_PAGE}   //*[@id="form"]/div/div[1]/div/h2/b

***Keywords***
Go to test cases page
    Click Element               xpath=${BTN_TEST_CASE}

Should be on test cases page
    Element Should Be Visible       xpath=${TEST_CASE_PAGE}