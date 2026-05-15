*** Settings ***
Resource            ../resources/common.robot
Resource            ../variables/config.robot
Suite Setup         Open Application
Suite Teardown      Close Application

*** Test Cases ***
Full End To End Flow
    # Step 1 - Verify home page
    Go To                           ${URL}
    Wait Until Page Contains        Welcome to the-internet    10s
    Title Should Be                 The Internet
    Log                             Home page loaded successfully

    # Step 2 - Login
    Go To                           ${URL}/login
    Wait Until Element Is Visible   id=username    10s
    Input Text                      id=username    ${USERNAME}
    Input Text                      id=password    ${PASSWORD}
    Click Button                    css=button[type='submit']
    Wait Until Page Contains        You logged into a secure area!    10s
    Page Should Contain             You logged into a secure area!
    Log                             Login successful

    # Step 3 - Go to dropdown
    Go To                           ${URL}/dropdown
    Wait Until Element Is Visible   id=dropdown    10s
    Select From List By Value       id=dropdown    1
    ${selected}=                    Get Selected List Label    id=dropdown
    Should Be Equal                 ${selected}    Option 1
    Log                             Dropdown selection verified

    # Step 4 - Go to infinite scroll
    Go To                           ${URL}/infinite_scroll
    Wait Until Page Contains        Infinite Scroll    10s
    Sleep                           2s
    Scroll Element Into View        css=.jscroll-added
    Wait Until Element Is Visible   css=.jscroll-added    10s
    Page Should Contain Element     css=.jscroll-added
    Log                             Infinite scroll verified

    Log To Console                  All steps passed successfully!