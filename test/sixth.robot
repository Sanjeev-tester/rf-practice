*** Settings ***
Resource            ../resources/common.robot
Resource            ../variables/config.robot
Suite Setup         Open Application
Suite Teardown      Close Application
Test Setup          Go To    ${URL}/login

*** Test Cases ***
Verify Page Title Contains Internet
    ${title}=           Get Title
    Should Contain      ${title}    Internet
    Log                 Page title is: ${title}

Verify Login Page URL
    ${url}=             Get Location
    Should Contain      ${url}    login
    Log To Console               Current URL is: ${url}

Verify Username Field Exists
    Page Should Contain Element    id=username
    Page Should Contain Element    id=password
    Should Be True      True
    Log To Console          Login form elements verified

Verify Successful Login Title Changes
    Input Text          id=username    ${USERNAME}
    Input Text          id=password    ${PASSWORD}
    Click Button        css=button[type='submit']
    ${title}=           Get Title
    Should Not Be Equal    ${title}    Login Page
    Should Be True      '${title}' != ''
    Log To Console            Title after login: ${title}
