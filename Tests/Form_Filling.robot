*** Settings ***
Library    SeleniumLibrary
Library    ../Utils/env_loader.py
Resource    ../Pages/Form_Page.robot
 
*** Test Cases ***
Form Filling
    Open OrangeHRM Login Page
    Enter Credentials
    Click Login
    Verify Successful Login
    click on myinfo
    Fill First Name    
    Fill Middle Name   
    Fill Last Name      
    Fill Employee Id  
    Fill other Id
    Fill Driver License
    Fill Driver license Expiry Date
    Nationality
    Marital Status
    Date of Birth
    Gender Female
    # Gender Male
    Click Save Button
    Click on Dashboard
    click on logout 
    select logout
    Close Browser Session
    Sleep    2