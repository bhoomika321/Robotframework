*** Settings ***
Library    SeleniumLibrary
Library    ../Utils/env_loader.py
Variables    ../Locators/logout_locators.py
 
*** Variables ***
${ENV_FILE}    .env  
 
*** Keywords ***
Open OrangeHRM Login Page
    ${url}=    Get Json Value    ${CURDIR}/../config.json    URL
    ${browser}=    Get Json Value    ${CURDIR}/../config.json    BROWSER
    Open Browser    ${url}    ${browser}
    Maximize Browser Window
 
Enter Credentials
    Load Env    ${ENV_FILE}
    ${USERNAME}=    Get Env Variable    USERNAME
    ${PASSWORD}=    Get Env Variable    PASSWORD
    Wait Until Element Is Visible    ${USERNAME_FIELD}    10s
    Input Text    ${USERNAME_FIELD}    ${USERNAME}
    Input Text    ${PASSWORD_FIELD}    ${PASSWORD}

Click Login
    Click Button    ${LOGIN_BUTTON}
 
Verify Successful Login
    Wait Until Element Is Visible    ${DASHBOARD}    10s
    Page Should Contain Element      ${DASHBOARD}

click on logout 
    Click Element    ${LOGOUT_LOCATORS}

select logout
    Click Element    ${LOGOUT}

Close Browser Session
    Close Browser