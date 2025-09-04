*** Settings ***
Library    SeleniumLibrary
Library    ../Utils/env_loader.py
Resource    ../Pages/Logout_Page.robot
 
*** Test Cases ***
Valid Login Test
    Open OrangeHRM Login Page
    Enter Credentials
    Click Login
    Verify Successful Login
    click on logout
    select logout
    Close Browser Session