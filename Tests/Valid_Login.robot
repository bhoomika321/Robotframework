*** Settings ***
Library    SeleniumLibrary
# Resource   ../Resource/login_page.robot
Library    ../Utils/env_loader.py
Variables    ../Pages/login_page.robot
Resource    ../Pages/login_page.robot
 
*** Test Cases ***
Valid Login Test
    Open OrangeHRM Login Page
    Enter Credentials
    Click Login
    Verify Successful Login
    Close Browser Session