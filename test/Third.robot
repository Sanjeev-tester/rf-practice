*** Settings ***
Resource            ../resources/common.robot
Resource            ../variables/config.robot
Suite Setup         Open Application
Suite Teardown      Close Application
Test Setup          Go To    ${URL}/dropdown

*** Test Cases ***
Select Option One From Dropdown
    Select From List By Value       id=dropdown    1
    ${selected}=    Get Selected List Label    id=dropdown
    Should Be Equal    ${selected}    Option 1

Select Option Two From Dropdown
    Select From List By Value       id=dropdown   2
    ${selected}=    Get Selected List Label    id=dropdown
    Should Be Equal    ${selected}   Option 2
