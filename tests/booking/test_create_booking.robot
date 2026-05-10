*** Settings ***
Library    RequestsLibrary
Library    Collections
Library    ../../utils/filereader_helper.py

Resource    ../../resources/keywords/booking_keywords.robot

Suite Setup    Setup Test Suite


*** Variables ***


*** Test Cases ***
Create Booking With Valid Data
    ${booking_data}=   Create Booking Payload    John    Doe    150.00    true    2024-07-01    2024-07-10    Breakfast included
    ${response}=   Create Booking    ${booking_data}
    ${expect_bookingdates}=    Get From Dictionary    ${booking_data}    bookingdates
    Verify Booking Id Not Empty    ${response}
    Verify Booking Dates    ${response}    ${expect_bookingdates}

Create Booking from Json
    ${booking_data}=    Read Json File    create_booking.json
    FOR    ${booking}    IN    @{booking_data}
            ${response}=   Create Booking    ${booking}
            ${expect_bookingdates}=    Get From Dictionary    ${booking}    bookingdates
            Verify Booking Id Not Empty    ${response}
            Verify Booking Dates    ${response}    ${expect_bookingdates}
    END
    
Create Booking from CSV
    ${booking_data}=    Read CSV As Dict    create_booking.csv
    FOR    ${row}    IN    @{booking_data}
            ${booking_payload}=    Create Booking Payload CSV    ${row}
            ${response}=    Create Booking    ${booking_payload}
            ${expect_bookingdates}=    Get From Dictionary    ${booking_payload}    bookingdates
            Verify Booking Id Not Empty    ${response}
            Verify Booking Dates    ${response}    ${expect_bookingdates}
    END
    
   

    
    
