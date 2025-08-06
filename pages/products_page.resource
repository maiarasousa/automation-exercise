***Settings***
Library    SeleniumLibrary

***Variables***
${MESSAGE_SEARCH_PRODUCT}    //*[@id="search_product"]
${BTN_SEARCH_PRODUCT}   //*[@id="submit_search"]
${BTN_PRODUCTS}    //*[@id="header"]/div/div/div/div[2]/div/ul/li[2]/a   
${SECTION_PRODUCTS}     /html/body/section[2]/div/div/div[2]/div
${MESSAGE_ALL_PRODUCTS}    /html/body/section[2]/div/div/div[2]/div/h2
${PRODUCT}    /html/body/section[2]/div/div/div[2]/div/div[2]/div/div[1]/div[1]
${IMAGE_PRODUCT}    /html/body/section[2]/div/div/div[2]/div/div[3]/div/div[1]/div[1]/img
${BTN_VIEW_PRODUCT}    /html/body/section[2]/div/div/div[2]/div/div[2]/div/div[2]/ul/li/a
${NAME_PRODUCT}    /html/body/section/div/div/div[2]/div[2]/div[2]/div/h2
${CATEGORY_PRODUCT}    /html/body/section/div/div/div[2]/div[2]/div[2]/div/p[1]
${PRICE_PRODUCT}    /html/body/section/div/div/div[2]/div[2]/div[2]/div/span/span
${AVAILABILITY_PRODUCT}    /html/body/section/div/div/div[2]/div[2]/div[2]/div/p[2]
${CONDITION_PRODUCT}    /html/body/section/div/div/div[2]/div[2]/div[2]/div/p[3]
${BRAND_PRODUCT}    /html/body/section/div/div/div[2]/div[2]/div[2]/div/p[4]

***Keywords***
Find product
    Input Text    xpath=${MESSAGE_SEARCH_PRODUCT}   Top
    Click Element    xpath=${BTN_SEARCH_PRODUCT}

Should see all products
    Element Should Be Visible   xpath=${SECTION_PRODUCTS}

Go to products
    Click Element    xpath=${BTN_PRODUCTS}
    Element Should Be Visible   xpath=${MESSAGE_ALL_PRODUCTS}
    Element Should Be Visible   xpath=${PRODUCT}
    Element Should Be Visible   xpath=${IMAGE_PRODUCT}

Choose product
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight)
    Click Element   xpath=${BTN_VIEW_PRODUCT}

Check product details
    Element Should Be Visible   xpath=${NAME_PRODUCT}
    Element Should Be Visible   xpath=${CATEGORY_PRODUCT}
    Element Should Be Visible   xpath=${PRICE_PRODUCT}
    Element Should Be Visible   xpath=${AVAILABILITY_PRODUCT}
    Element Should Be Visible   xpath=${CONDITION_PRODUCT}
    Element Should Be Visible   xpath=${BRAND_PRODUCT}