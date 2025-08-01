*** Settings ***
Documentation     A test suite with a Fin Message Template Scenario
...
...               This test has a workflow that is created using keywords in
...               the imported resource file.
Resource          resource.robot

*** Test Cases ***
Fin Message Template
    Open Browser To Login Page
    Input Username    ${VALID USER}
    Input Password    ${VALID PASSWORD}
    Submit Credentials
    Welcome Page Should Be Open
    Set Selenium Speed    ${DELAY}
    Click Fin Message Template
    Set Selenium Speed    ${DELAY}
    Enter Template Name and Search
    Set Selenium Speed    ${DELAY}
    Click Robot Test Template
    Set Selenium Speed    ${DELAY}
    Enter Text In Narrative Body
    Set Selenium Speed    ${DELAY}
    Select Swift Option From Dropdown
    Set Selenium Speed    ${DELAY}
    Logout From The Portal
    [Teardown]    Close Browser