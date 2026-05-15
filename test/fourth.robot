*** Settings ***
Resource            ../resources/common.robot
Resource            ../variables/config.robot
Suite Setup         Open Application
Suite Teardown      Close Application
Test Setup          Go To    ${URL}/infinite_scroll

*** Test Cases ***
Verify Page Title Is Visible
    Wait Until Page Contains        Infinite Scroll    10s
    Page Should Contain             Infinite Scroll

Scroll Down And Wait For New Content
    ${footer}=    Set Variable    css=.jscroll-added
    Scroll Element Into View        css=.jscroll-added
    Wait Until Element Is Visible   css=.jscroll-added    10s
    Page Should Contain Element     css=.jscroll-added

Wait With Sleep And Verify
    Sleep                           2s
    Page Should Contain             Infinite Scroll
    Log                             Page loaded successfully after sleep
