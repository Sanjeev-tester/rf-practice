*** Settings ***
Resource            ../resources/common.robot
Resource            ../variables/config.robot
Suite Setup         Open Application
Suite Teardown      Close Application

*** Variables ***
@{USERNAMES}        tomsmith        wronguser       tomsmith
@{PASSWORDS}        SuperSecretPassword!    wrongpass       wrongpass
@{EXPECTED}         success         fail            fail

*** Test Cases ***
Verify Multiple Users Login
    FOR    ${user}    ${password}    ${expected}    IN ZIP
    ...    ${USERNAMES}    ${PASSWORDS}    ${EXPECTED}

        Go To           ${URL}/login
        Wait Until Element Is Visible    id=username    10s
        Clear Element Text    id=username
        Clear Element Text    id=password
        Input Text      id=username    ${user}
        Input Text      id=password    ${password}
        Log To Console  Testing user: ${user} | Expected: ${expected}
        Click Button    css=button[type='submit']
        Sleep           2s

        Run Keyword If    '${expected}' == 'success'
        ...    Page Should Contain    secure area
        ...    ELSE
        ...    Page Should Contain Element    css=.flash.error
        Log    User: ${user} | Expected: ${expected}
        Go To    ${URL}/login
        Sleep    1s

    END