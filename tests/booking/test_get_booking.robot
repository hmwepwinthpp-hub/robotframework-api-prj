*** Settings ***
Library    RequestsLibrary
Library    Collections

Resource    ../../resources/common/api_session.robot
Resource    ../../resources/keywords/booking_keywords.robot

Suite Setup    Setup Test Suite

*** Variables ***

*** Test Cases ***
Get All Bookings
    ${data}=    Get All Bookings
    Should Not Be Empty    ${data}

Get Booking filtered By Name
    ${data}=    Filter Bookings By Name    John    Doe
    Should Not Be Empty    ${data}


Verfiy Booking By ID
    Get Booking By ID    ${BOOKING_ID}
