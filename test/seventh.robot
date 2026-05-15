*** Settings ***
Resource            ../resources/common.robot
Resource            ../variables/config.robot
Suite Setup         Open Application
Suite Teardown      Close Application
Test Setup          Go To    ${URL}/login

*** Test Cases ***
Capture And Verify Page Title
    ${title}=           Get Title
    Log                 Page title is: ${title}
    Should Contain      ${title}    Internet

Capture And Verify Current URL
    ${url}=             Get Location
    Log                 Current URL: ${url}
    Should Contain      ${url}    login

Capture Text After Login
    Input Text          id=username    ${USERNAME}
    Input Text          id=password    ${PASSWORD}
    Click Button        css=button[type='submit']
    ${message}=         Get Text       css=.flash.success
    Log                 Success message: ${message}
    Should Contain      ${message}    You logged into a secure area!

Capture And Verify Input Field Value
    Input Text              id=username    ${USERNAME}
    ${value}=               Get Element Attribute    id=username    placeholder
    Log                     Placeholder value: ${value}
    Should Be Equal         ${value}    Username