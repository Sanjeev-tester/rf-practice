*** Settings ***
Resource            ../resources/common.robot
Resource            ../variables/config.robot
Suite Setup         Open Application
Suite Teardown      Close Application
Test Setup          Go To    ${URL}/login

*** Test Cases ***
Verify Successful Login
    Input Text          id=username     ${USERNAME}
    Input Text          id=password     ${PASSWORD}
    Click Button        css=button[type='submit']
    Page Should Contain    secure area
