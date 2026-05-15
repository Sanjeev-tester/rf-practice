*** Settings ***
Resource            ../resources/common.robot
Resource            ../variables/config.robot
Library             String
Library             OperatingSystem
Library             Collections
Suite Setup         Open Application
Suite Teardown      Close Application

*** Variables ***
${CSV_FILE}         ${CURDIR}/../testdata/users.csv

*** Test Cases ***
Data Driven Login Test Using CSV
    ${content}=         Get File            ${CSV_FILE}
    ${lines}=           Split To Lines      ${content}
    ${lines}=           Get Slice From List    ${lines}    1

    FOR    ${line}    IN    @{lines}
        ${columns}=         Split String        ${line}    ,
        ${username}=        Set Variable        ${columns}[0]
        ${password}=        Set Variable        ${columns}[1]
        ${expected}=        Set Variable        ${columns}[2]

        Go To               ${URL}/login
        Wait Until Element Is Visible    id=username    10s
        Input Text          id=username    ${username}
        Input Text          id=password    ${password}
        Click Button        css=button[type='submit']
        Sleep               2s

        Run Keyword If    '${expected}' == 'success'
        ...    Page Should Contain    secure area
        ...    ELSE
        ...    Page Should Contain    invalid

        Log    User: ${username} | Expected: ${expected}
    END