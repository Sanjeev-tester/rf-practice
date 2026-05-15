*** Settings ***
Resource            ../resources/common.robot
Resource            ../variables/config.robot
Suite Setup         Open Application
Suite Teardown      Close Application

*** Keywords ***
Login To Application
    [Arguments]    ${user}    ${pass}
    Go To          ${URL}/login
    Wait Until Element Is Visible    id=username    10s
    Input Text     id=username    ${user}
    Input Text     id=password    ${pass}
    Click Button   css=button[type='submit']

Verify Login Success
    Wait Until Page Contains    secure area    10s
    Page Should Contain         secure area
    Capture Page Screenshot     login_success.png
    Log                         Login verified successfully!

Verify Login Failure
    Wait Until Page Contains    invalid    10s
    Page Should Contain         invalid
    Log                         Login failure verified!

Logout From Application
    Click Element    css=a[href='/logout']
    Wait Until Page Contains    You logged out    10s
    Log              Logged out successfully!

*** Test Cases ***
Verify Valid User Login And Logout
    Login To Application    ${USERNAME}    ${PASSWORD}
    Verify Login Success
    Logout From Application

Verify Invalid User Login
    Login To Application    wronguser    wrongpass
    Verify Login Failure

Verify Multiple Users Using Custom Keywords
    FOR    ${user}    ${password}    ${expected}    IN ZIP
    ...    ${USERNAMES}    ${PASSWORDS}    ${EXPECTED}
        Login To Application    ${user}    ${password}
        Run Keyword If    '${expected}' == 'success'
        ...    Verify Login Success
        ...    ELSE
        ...    Verify Login Failure
    END