*** Settings ***
Resource            ../resources/common.robot
Resource            ../variables/config.robot
Suite Setup         Open Application
Suite Teardown      Close Application
Test Setup          Go To    ${URL}

*** Test Cases ***
Capture Screenshot Of Home Page
    Go To                       ${URL}
    Wait Until Page Contains    Welcome to the-internet    10s
    Capture Page Screenshot     homepage.png
    Log                         Screenshot captured!

Search Using Keyboard Enter Key
    Go To                       ${URL}/login
    Wait Until Element Is Visible    id=username    10s
    Input Text                  id=username    ${USERNAME}
    Press Keys                  id=username    ENTER
    Log                         Pressed ENTER on username field

Hover Over Element
    Go To                       ${URL}
    Wait Until Page Contains    Welcome to the-internet    10s
    Mouse Over                  css=a[href='/login']
    Log                         Hovered over login link

Double Click On Input Field
    Go To                       ${URL}/login
    Wait Until Element Is Visible    id=username    10s
    Double Click Element        id=username
    Log                         Double clicked username field

Capture Screenshot On Login
    Go To                       ${URL}/login
    Input Text                  id=username    ${USERNAME}
    Input Text                  id=password    ${PASSWORD}
    Capture Page Screenshot     before_login.png
    Click Button                css=button[type='submit']
    Wait Until Page Contains    secure area    10s
    Capture Page Screenshot     after_login.png
    Log                         Screenshots captured before and after login