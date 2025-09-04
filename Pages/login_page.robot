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
Empty login
    Wait Until Element Is Visible    ${USERNAME_FIELD}    10s
    Input Text    ${USERNAME_FIELD}    ${EMPTY}
    Input Text    ${PASSWORD_FIELD}    ${EMPTY}
    Sleep    4
 
Click Login
    Click Button    ${LOGIN_BUTTON}
 
Verify Successful Login
    Wait Until Element Is Visible    ${DASHBOARD}    10s
    Page Should Contain Element      ${DASHBOARD}
 
Verify Error Page
    Wait Until Element Is Visible    ${ERROR_MESSAGE}    10s
    Page Should Contain Element    ${ERROR_MESSAGE}
 
Verify Empty Login Error
    Wait Until Element Is Visible    ${REQUIRED}    10s
    Page Should Contain Element      ${REQUIRED}
Close Browser Session
    Close Browser
 