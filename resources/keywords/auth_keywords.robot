*** Settings ***
Library    RequestsLibrary
Library    Collections    



*** Keywords ***
Create Auth Token
    [Arguments]    ${username}    ${password}
    ${payload}=    Create Dictionary    username=${username}    password=${password}
    ${response}=   POST On Session    booking_api    /auth    json=${payload}
    Log    ${response.json()}    console=yes
    Should Be Equal As Integers    ${response.status_code}    200
    ${token}=     Get From Dictionary    ${response.json()}    token
    RETURN     ${token}

