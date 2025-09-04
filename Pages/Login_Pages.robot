# *** Settings ***
# Library    SeleniumLibrary
# Library    Collections
# Library    SeleniumLibrary
# Variables    ../Locators/locators.py
# Library    ../Utils/env_loader.py
 
# *** Keywords ***
# Open Login Page
#     ${url}=    Get Json Value    ${CURDIR}/../config.json    URL
#     ${browser}=    Get Json Value    ${CURDIR}/../config.json    BROWSER
#     Open Browser    ${url}    ${browser}
#     Maximize Browser Window
 
# Click on the Element
#     [Arguments]    ${locator}
#     Wait Until Element Is Visible    ${${locator}}    10s
#     Click Element    ${${locator}}
 
# Give the Input
#     [Arguments]    ${locator}    ${input_data}
#     Wait Until Element Is Visible    ${${locator}}    10s
#     Input Text    ${${locator}}    ${${input_data}}
 
# Select From Dropdown
#     [Arguments]    ${locator}    
#     Wait Until Element Is Visible    ${${locator}}    10s
#     Wait Until Page Contains Element    ${${locator}}    10s
#     Wait Until Keyword Succeeds    5x    2s    Click Element    ${${locator}}   