***Settings***
Library    SeleniumLibrary
Library           FakerLibrary       locale=en_US

***Variables***
${CONTACT_US_PAGE}    //*[@id="contact-page"]/div[2]/div[1]/div/h2
${INPUT_USERNAME}       //*[@data-qa="name"]
${INPUT_EMAIL}          //*[@data-qa="email"]
${INPUT_SUBJECT}    //*[@data-qa="subject"]
${INPUT_MESSAGE}    //*[@data-qa="message"]
${INPUT_UPLOAD_FILE}    //*[@id="contact-us-form"]/div[5]/input
${BTN_SUBMIT}    //*[@data-qa="submit-button"]
${ACCEPT_ALERT}   accept
${MESSAGE_SEND_SUCCESS}    //*[contains(text(),'Success! Your details have been submitted successfully.')]
${BTN_RETURN_HOME}    //*[@id="form-section"]/a

***Keywords***
Fill the form contact us
    Element Should Be Visible    xpath=${CONTACT_US_PAGE}
    ${UserName}            FakerLibrary.UserName
    Input Text        xpath=${INPUT_USERNAME}     ${UserName}
    ${Email}           FakerLibrary.Email
    Input Text        xpath=${INPUT_EMAIL}      ${Email}
    Input Text        xpath= ${INPUT_SUBJECT}       Information about a product
    Input Text        xpath=${INPUT_MESSAGE}       Hi! I’d like more information about a product, please.
    Choose File       xpath=${INPUT_UPLOAD_FILE}      ${EXECDIR}/data/image/Test_Qa.jpg
    Click Button      xpath=${BTN_SUBMIT}
    Handle Alert      action=${ACCEPT_ALERT} 
Message should be sent successfully
    Element Should Be Visible           xpath=${MESSAGE_SEND_SUCCESS}

Return to home
    Click Element    xpath=${BTN_RETURN_HOME}


