*** Settings ***
Resource            ../resources/common.robot
Resource            ../variables/config.robot
Suite Setup         Open Application
Suite Teardown      Close Application

*** Test Cases ***
Verify Website Opens Successfully
    Title Should Be     The Internet