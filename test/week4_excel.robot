*** Settings ***
Resource            ../resources/common.robot
Resource            ../variables/config.robot
Library             Collections
Suite Setup         Open Application
Suite Teardown      Close Application

*** Variables ***
${EXCEL_FILE}       ${CURDIR}/../testdata/users.xlsx

*** Test Cases ***
Data Driven Login Test Using Excel
    ${filepath}=    Set Variable    ${EXCEL_FILE.replace('\\', '/')}
    ${wb}=          Evaluate    __import__('openpyxl').load_workbook(r'${filepath}')
    ${ws}=          Evaluate    $wb.active
    ${rows}=        Evaluate    list($ws.iter_rows(min_row=2, values_only=True))

    FOR    ${row}    IN    @{rows}
        ${username}=    Set Variable    ${row}[0]
        ${password}=    Set Variable    ${row}[1]
        ${expected}=    Set Variable    ${row}[2]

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