*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource    ../../resources/common/api_session.robot
Resource    ../../resources/keywords/auth_keywords.robot
Suite Setup    Create API Session

*** Variables ***
${USERNAME}    admin
${PASSWORD}    password123


*** Test Cases ***
Create Token With Valid Credentials
    ${token}=    Create Auth Token    ${USERNAME}    ${PASSWORD}
    Log    ${token}    console=yes
    Should Not Be Empty    ${token}


