*** Settings ***
Documentation     A resource file with reusable keywords and variables.
...
...               The system specific keywords created here form our own
...               domain specific language. They utilize keywords provided
...               by the imported SeleniumLibrary.
Library           SeleniumLibrary
Library           String

*** Variables ***
${SERVER}         netlink.com/swp/group/messmgmt
${BROWSER}        Firefox
${DELAY}          4
${VALID USER}     fsdds
${VALID PASSWORD}    Mars2020
${LOGIN URL}      https://${SERVER}/
${WELCOME URL}    https://${SERVER}/
${ERROR URL}      https://${SERVER}/
${SAMPLE TEMP}    ROBOT_TEST_1

*** Keywords ***
Open Browser To Login Page
    Open Browser    ${LOGIN URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    ${DELAY}
    Login Page Should Be Open
    Set Selenium Speed    ${DELAY}
    Click Element    css:div.auth_OL

Login Page Should Be Open
    Set Selenium Speed    ${DELAY}
    Wait Until Page Contains     Management 7.4
    Title Should Be    Management 7.4

Go To Login Page
    Go To    ${LOGIN URL}
    Login Page Should Be Open

Input Username
    [Arguments]    ${username}
    Input Text    gwt-debug-platform_login-username    ${username}

Input Password
    [Arguments]    ${password}
    Input Text    gwt-debug-platform_login-password    ${password}

Submit Credentials
    Click Button    gwt-debug-platform_login-logon

Welcome Page Should Be Open
    Location Should Be    ${WELCOME URL}
    Wait Until Page Contains     Message Management 7.4
    Title Should Be    Message Management 7.4

Click Fin Message Template
    Click Element   (//a[contains(text(),'FIN Message: Templates')])[2]

Enter Template Name and Search
    Select Frame  gwt-debug-Alliance_Access_Entry-frame
    Input Text    gwt-debug--messenger-finCreationTemplate-search-criteria-fieldTemplateName    ROBOT_TEST_1
    Click Button    gwt-debug--messenger-finCreationTemplate-search-criteria-actionSubmit

Click Robot Test Template
    Click Element   //div[contains(text(),'ROBOT_TEST_1')]

Enter Text In Narrative Body
    Select Frame  TMPL_FIN
    Click Element    gwt-debug--messenger-finCreationTemplate-editor/1/IMessage/Body/1/Document/MT199/F79a/F79/Narrative/Line
    ${ret}=     Generate Random String  12
    Execute javascript
    ...    _editor = document.querySelectorAll("div.CodeMirror")[0].CodeMirror;
    ...    _editor.setValue("A sample automation message ${ret}");

Select Swift Option From Dropdown
    Click Element   gwt-debug--messenger-finCreationTemplate-editor-actionDisposeTo
    Click Element   //td[contains(.,'Swift')]

Logout From The Portal
    Reload Page
    Click Element   //div[contains(text(),'Logout')]
    Click Button    gwt-debug-dialog-ask-0-ok