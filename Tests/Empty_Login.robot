*** Settings ***
Library    SeleniumLibrary
# Resource   ../Resource/login_page.robot
Library    ../Utils/env_loader.py
Variables    ../Pages/login_page.robot
Resource    ../Pages/login_page.robot
 
*** Test Cases ***
Invalid login Test
    Open OrangeHRM Login Page
    Empty login
    Click Login
    Verify Empty Login Error
    Close Browser Session
 
 