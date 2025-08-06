
***Settings***
Library    SeleniumLibrary
Library           FakerLibrary       locale=en_US

***Variables***
${BTN_SIGNUP_LOGIN}    //*[@id="header"]/div/div/div/div[2]/div/ul/li[4]/a
${REGISTRATION_PAGE}    //h2[contains(text(), 'New User Signup!')]
${INPUT_NAME}          //*[@data-qa="signup-name"] 
${INPUT_EMAIL}         //*[@data-qa="signup-email"] 
${BTN_SIGNUP}    //*[@data-qa="signup-button"]
${MESSAGE_SIGNUP_PAGE_VISIBLE}    //*[contains(text(),'Enter Account Information')]
${BTN_GENDER}   //*[@id="id_gender2"]
${INPUT_PASSWORD}    //*[@data-qa="password"]
${BTN_DAY_OF_BIRTH}    //*[@id="days"]
${BTN_MONTH_OF_BIRTH}    //*[@id="months"]
${BTN_YEAR_OF_BIRTH}    //*[@id="years"]
${INPUT_USERNAME}    //*[@data-qa="first_name"]
${INPUT_LAST_NAME}    //*[@data-qa="last_name"]
${INPUT_COMPANY}    //*[@data-qa="company"]
${INPUT_ADDRESS}    /html/body/section/div/div/div/div[1]/form/p[4]/input
${BTN_COUNTRY}    //*[@id="country"]
${INPUT_STATE}    //*[@id="state"]
${INPUT_CITY}    //*[@id="city"]
${INPUT_ZIP_CODE}    //*[@id="zipcode"]
${INPUT_MOBILE_NUMBER}    //*[@id="mobile_number"]
${BTN_CREATE_ACCOUNT}    //*[@data-qa="create-account"]
${MESSAGE_ACCOUNT_CREATED}    //*[contains(text(), 'Account Created!')]
${BTN_CONTINUE}    //*[@data-qa="continue-button"]  
${MESSAGE_LOGGED_IN}    //*[contains(text(), 'Logged in as')]
${MESSAGE_EMAIL_ALREADY_EXISTS}    //*[contains(text(), 'Email Address already exist!')]

***Keywords***
Should be on registration page
    Sleep   2
    Click Element    xpath=${BTN_SIGNUP_LOGIN}
    Element Should Be Visible    xpath=${REGISTRATION_PAGE}

Register new user with valid data
    ${UserName}            FakerLibrary.UserName
    Input Text        xpath=${INPUT_NAME}       ${UserName}
    ${Email}           FakerLibrary.Email 
    Input Text        xpath=${INPUT_EMAIL}      ${Email}
    Click Button       xpath=${BTN_SIGNUP}
    Sleep      2
    Element Should Be Visible        xpath=${MESSAGE_SIGNUP_PAGE_VISIBLE}
    Click Element        xpath=${BTN_GENDER}
    ${Password}        FakerLibrary.Password
    Input Password       xpath=${INPUT_PASSWORD}       ${Password}
    Click Element        xpath=${BTN_DAY_OF_BIRTH} 
    Select From List By Value        xpath=${BTN_DAY_OF_BIRTH}       12
    ${DateOf_Birth}    FakerLibrary.DateOfBirth
    Click Element        xpath=${BTN_MONTH_OF_BIRTH}
    Select From List By Value        xpath=${BTN_MONTH_OF_BIRTH}     7
    Click Element        xpath=${BTN_YEAR_OF_BIRTH}
    Select From List By Value        xpath=${BTN_YEAR_OF_BIRTH}     1978
    Input Text        xpath=${INPUT_USERNAME}      ${UserName}
    ${Last_Name}       FakerLibrary.LastName
    Input Text        xpath=${INPUT_LAST_NAME}    ${Last_Name}
    ${Company}         FakerLibrary.Company
    Input Text        xpath=${INPUT_COMPANY}      ${Company}
    ${Address}         FakerLibrary.Address
    Input Text        xpath=${INPUT_ADDRESS}       ${Address}
    Select From List By Value        xpath=${BTN_COUNTRY}       United States
    ${State}           FakerLibrary.State
    Input Text        xpath=${INPUT_STATE}       ${State}
    ${City}            FakerLibrary.City
    Input Text        xpath=${INPUT_CITY}       ${City}
    ${Zip_Code}        FakerLibrary.ZipCode
    Input Text        xpath=${INPUT_ZIP_CODE}     ${Zip_Code}
    ${PhoneNumber}     FakerLibrary.PhoneNumber
    Input Text        xpath=${INPUT_MOBILE_NUMBER}       ${PhoneNumber}
    Click Element        xpath=${BTN_CREATE_ACCOUNT}

Account should be created
    Element Should Be Visible        xpath=${MESSAGE_ACCOUNT_CREATED}
    Click Element        xpath=${BTN_CONTINUE}
    Element Should Be Visible        xpath=${MESSAGE_LOGGED_IN}

Submit form with duplicate email
    Input Text        xpath=${INPUT_NAME}      Mariana   
    Input Text        xpath=${INPUT_EMAIL}    marianasilva@gmail.com
    Click Button      xpath=${BTN_SIGNUP}

Should see email already exists alert
    Sleep        2
    Element Should Be Visible        xpath=${MESSAGE_EMAIL_ALREADY_EXISTS}