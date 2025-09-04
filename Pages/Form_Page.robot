*** Settings ***
Library    SeleniumLibrary
Library    ../Utils/env_loader.py
Variables    ../Locators/Form_Locators.py 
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

click on myinfo
    Click Element    ${MY_INFO}
    Wait Until Page Contains Element    ${FIRST_NAME}    10s

Fill First Name
    Load Env    
    ${MYFIRSTNAME}=    Get Env Variable    MYFIRST_NAME
    Click Element    ${FIRSTNAME}
    Press Keys    ${FIRSTNAME}    CTRL+A+DELETE
    Input Text    ${FIRSTNAME}    ${MYFIRSTNAME}

Fill Middle Name
    Load Env    
    ${MYMIDDLENAME}=    Get Env Variable    MYMIDDLE_NAME
    Click Element    ${MIDDLE_NAME}
    Press Keys    ${MIDDLE_NAME}    CTRL+A+DELETE
    Input Text    ${MIDDLE_NAME}    ${MYMIDDLENAME}

Fill Last Name
    Load Env    
    ${MYLASTNAME}=    Get Env Variable    MYLAST_NAME
    Click Element    ${LAST_NAME}
    Press Keys    ${LAST_NAME}    CTRL+A+DELETE
    Input Text    ${LAST_NAME}    ${MYLASTNAME}

Fill Employee Id
    Load Env    
    ${MYEMPLOYEEID}=    Get Env Variable    MYEMPLOYEE_ID
    Click Element    ${EMPLOYEE_ID}
    Press Keys    ${EMPLOYEE_ID}    CTRL+A+DELETE
    Input Text    ${EMPLOYEE_ID}    ${MYEMPLOYEEID}

Fill other Id
    Load Env
    ${MYOTHERID}=    Get Env Variable    MYOTHER_ID
    Click Element    ${OTHER_ID_XPATH}
    Press Keys    ${OTHER_ID_XPATH}    CTRL+A+DELETE
    Input Text    ${OTHER_ID_XPATH}    ${MYOTHERID}

Fill Driver License
    Load Env
    ${MYDEIVERLICENSE}=    Get Env Variable    DRIVER_LICENSE
    Click Element    ${LICENSE_NO_XPATH}
    Press Keys    ${LICENSE_NO_XPATH}    CTRL+A+DELETE
    Input Text    ${LICENSE_NO_XPATH}    ${MYDEIVERLICENSE}
Fill Driver license Expiry Date
    Load Env
    ${EXPIRYDATE}=    Get Env Variable    LICENSE_EXP
    Click Element    ${LICENSE_EXP_XPATH}
    Press Keys    ${LICENSE_EXP_XPATH}    CTRL+A+DELETE
    Input Text    ${LICENSE_EXP_XPATH}    ${EXPIRYDATE}
    Sleep    1

Nationality
    Click Element    ${NATIONALITY_XPATH}
    Click Element    //div[@role='option' and normalize-space()='Indian']    
    Sleep    1
Marital Status
    # Load Env
    # ${MARITAL}=    Get Env Variable    MARITAL_STATUS
    Click Element    ${MARITAL_STATUS_XPATH}
    Click Element    ${STATUS}


Date of Birth
    Load Env
    ${DATE_OF_BIRTH}=    Get Env Variable   DATEOFBIRTH
    Click Element    ${DOB_XPATH}
    Press Keys    ${DOB_XPATH}    CTRL+A+DELETE
    Input Text    ${DOB_XPATH}    ${DATE_OF_BIRTH}
    Sleep    4

Gender Female
    Click Element    ${GENDER_FEMALE_XPATH}
Gender Male
    Click Element    ${GENDER_MALE_XPATH}

Click Save Button
    Click Button    ${SAVE_BUTTON_XPATH}
    Sleep    3

Click on Dashboard
    Click Element    ${DASHBOARD_LOGOUT}
    Sleep    2
click on logout 
    Click Element    ${LOGOUT_LOCATORS}
select logout
    Click Element    ${LOGOUT}
Close Browser Session
    Close Browser