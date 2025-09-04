*** Settings ***
Library    SeleniumLibrary
Variables    ../Locators/locators.py
Library    ../Utils/env_loader.py
 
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
 
Invalid Login
    ${invaliduser}=    Get Json Value    ${CURDIR}/../config.json    INVALIDUSER
    ${invalidpassword}=    Get Json Value    ${CURDIR}/../config.json    INVALIDPASSWORD
    Wait Until Element Is Visible    ${USERNAME_FIELD}    10s
    Input Text    ${USERNAME_FIELD}    ${invaliduser}
    Input Text    ${PASSWORD_FIELD}    ${invalidpassword}
 
 
Click Login
    Click Button    ${LOGIN_BUTTON}
 
Verify Successful Login
    Wait Until Element Is Visible    ${DASHBOARD}    10s
    Page Should Contain Element      ${DASHBOARD}
 
Verify Error Page
    Wait Until Element Is Visible    //div[@class='oxd-alert-content oxd-alert-content--error']    10s
    Page Should Contain Element    //div[@class='oxd-alert-content oxd-alert-content--error']
Close Browser Session
    Close Browser