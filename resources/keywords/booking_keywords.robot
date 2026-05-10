*** Settings ***
Library    RequestsLibrary
Library    Collections

Resource    ../common/api_session.robot

*** Keywords ***
Setup Test Suite
    Create API Session
    Create Booking and Store ID

Create Booking
    [Arguments]    ${booking_data}
    ${response}=   POST On Session    booking_api    /booking    json=${booking_data}
    Log    ${response.json()}    console=yes
    Should Be Equal As Integers    ${response.status_code}    200
    RETURN     ${response.json()}

Create Booking and Store ID
    ${booking_data}=   Create Booking Payload    John    Doe    150.00    true    2024-07-01    2024-07-10    Breakfast included
    ${response}=   Create Booking    ${booking_data}
    ${booking_id}=    Get From Dictionary    ${response}    bookingid
    Set Suite Variable    ${BOOKING_ID}    ${booking_id}
    Log    Created Booking ID: ${BOOKING_ID}    console=yes


Create Booking Payload
    [Arguments]    ${first_name}    ${last_name}    ${total_price}    ${deposit_paid}    ${checkin}    ${checkout}    ${additional_needs}
    ${price}=      Convert To Number    ${total_price}
    ${deposit}=    Convert To Boolean    ${deposit_paid}
    &{bookingdates}=    Create Dictionary
    ...    checkin=${checkin}
    ...    checkout=${checkout}
    &{booking_data}=    Create Dictionary
    ...    firstname=${first_name}
    ...    lastname=${last_name}
    ...    totalprice=${price}
    ...    depositpaid=${deposit}
    ...    bookingdates=${bookingdates}
    ...    additionalneeds=${additional_needs}
    
    Log    Booking Payload: ${booking_data}    console=yes
    RETURN     ${booking_data}

Create Booking PayLoad CSV
    [Arguments]    ${row}
    ${price}=      Convert To Number    ${row}[totalprice]
    ${deposit}=    Convert To Boolean    ${row}[depositpaid]
    ${bookingdates}=    Create Dictionary
    ...    checkin=${row}[checkin]
    ...    checkout=${row}[checkout]
    ${booking_data}=    Create Dictionary
    ...    firstname=${row}[firstname]
    ...    lastname=${row}[lastname]
    ...    totalprice=${price}
    ...    depositpaid=${deposit}
    ...    bookingdates=${bookingdates}
    ...    additionalneeds=${row}[additionalneeds]
    
    Log    Booking Payload: ${booking_data}    console=yes
    RETURN     ${booking_data}

Get All Bookings
    ${response}=   GET On Session    booking_api    /booking
    # Log    ${response.json()}    console=yes
    Should Be Equal As Integers    ${response.status_code}    200
    RETURN     ${response.json()}


# Get Booking By ID
#     [Arguments]    ${booking_id}
#     ${response}=   GET On Session    booking_api    /booking/${booking_id}
#     Log    ${response.json()}    console=yes
#     Should Be Equal As Integers    ${response.status_code}    200
#     RETURN     ${response.json()}

Get Booking By ID
    [Arguments]    ${booking_id}    ${expected_status}=200

    ${response}=   GET On Session    booking_api    
    ...    /booking/${booking_id}    
    ...    expected_status=any
    Log    ${response.status_code}    console=yes
    Should Be Equal As Integers    ${response.status_code}    ${expected_status}
    IF    ${response.status_code} == 200
            ${body_response}=    Set Variable    ${response.json()}
            Should Be Equal As Strings    ${body_response}[firstname]    John
            Should Be Equal As Strings    ${body_response}[lastname]     Doe     
    ELSE
            Log    Booking with ID ${booking_id} not found. Status code: ${response.status_code}    console=yes
            Should Be Equal As Strings    ${response.text}    Not Found   
    END

Update Booking
    [Arguments]    ${booking_id}    ${updated_data}    ${AUTH_TOKEN}
      ${headers}=    Create Dictionary
    ...    Content-Type=application/json
    ...    Accept=application/json
    ...    Cookie=token=${AUTH_TOKEN}
    ${response}=   PUT On Session    booking_api    /booking/${booking_id}    headers=${headers}    json=${updated_data}
    Log    ${response.json()}    console=yes
    Should Be Equal As Integers    ${response.status_code}    200
    RETURN     ${response}    

Delete Booking
    [Arguments]    ${booking_id}    ${AUTH_TOKEN}
      ${headers}=    Create Dictionary
    ...    Content-Type=application/json
    ...    Cookie=token=${AUTH_TOKEN}
    ${response}=   DELETE On Session    booking_api    /booking/${booking_id}    headers=${headers}
    Should Be Equal As Integers    ${response.status_code}    201
    

Filter Bookings By Name
    [Arguments]    ${first_name}    ${last_name}
    ${params}=    Create Dictionary    firstname=${first_name}    lastname=${last_name}
    ${response}=  GET On Session    booking_api    /booking    params=${params}
    Log    ${response.json()}    console=yes
    Should Be Equal As Integers    ${response.status_code}    200
    RETURN     ${response.json()}

Filter Booking By Date Range
    [Arguments]    ${checkin}    ${checkout}
    ${params}=    Create Dictionary    checkin=${checkin}    checkout=${checkout}
    ${response}=  GET On Session    booking_api    /booking    params=${params}
    Log    ${response.json()}    console=yes
    Should Be Equal As Integers    ${response.status_code}    200
    RETURN     ${response.json()}

Verify Booking Dates
    [Arguments]    ${booking_response}    ${expected_booking_dates}
    # Verify that bookingdates exists in the response
    Dictionary Should Contain Key    ${booking_response}[booking]    bookingdates
    ${booking_dates}=    Get From Dictionary    ${booking_response}[booking]    bookingdates
    Log    Booking Dates: ${booking_dates}    console=yes
    Should Be Equal    ${booking_dates}    ${expected_booking_dates}

Verify Booking Id Not Empty
    [Arguments]    ${booking_response}
    Dictionary Should Contain Key    ${booking_response}    bookingid
    ${booking_id}=    Get From Dictionary    ${booking_response}    bookingid
    Log    Booking ID: ${booking_id}    console=yes
    # Should Not Be Empty    ${booking_id}   Booking ID should not be empty
    Should Be True         ${booking_id} > 0    msg=Booking ID should not be empty

Verify Checkin And Checkout Dates
    [Arguments]    ${booking_response}    ${expected_checkin}    ${expected_checkout}
    ${booking_dates}=    Get From Dictionary    ${booking_response}[booking]    bookingdates
    ${actual_checkin}=    Get From Dictionary    ${booking_dates}    checkin
    ${actual_checkout}=    Get From Dictionary    ${booking_dates}    checkout
    
    Log    Expected Checkin: ${expected_checkin}, Actual Checkin: ${actual_checkin}    console=yes
    Log    Expected Checkout: ${expected_checkout}, Actual Checkout: ${actual_checkout}    console=yes
    
    Should Be Equal    ${actual_checkin}    ${expected_checkin}    Checkin date mismatch
    Should Be Equal    ${actual_checkout}    ${expected_checkout}    Checkout date mismatch


