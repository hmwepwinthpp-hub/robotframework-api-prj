# Robot Framework API Automation Project

## Overview

This project is an API automation testing framework built using:

- Robot Framework
- RequestsLibrary
- Python
- Data-driven testing
- Modular keyword-driven architecture

The framework is designed for scalable REST API testing with reusable keywords, externalized test data, and clean project organization.

# Framework Design
- Modular Keyword-Driven Approach
- API requests are abstracted into reusable keywords
- Common session handling is centralized
- Tests remain readable and maintainable

---
# Example Execution
robot tests/
robot tests/auth/

# Run Single Test File
robot tests/booking/test_create_booking.robot

# Run with Custom Output Directory
robot -d reports tests/


---
# Project Structure

```bash
robotframework-api-prj/
│
├── resources/
│   ├── common/
│   │   └── api_session.robot
│   │
│   └── keywords/
│       ├── auth_keywords.robot
│       └── booking_keywords.robot
│
├── tests/
│   ├── auth/
│   │   └── test_auth.robot
│   │
│   └── booking/
│       ├── test_create_booking.robot
│       ├── test_delete_booking.robot
│       ├── test_e2e_booking.robot
│       ├── test_get_booking.robot
│       └── test_update_booking.robot
│
├── test_data/
│   ├── create_booking.csv
│   └── create_booking.json
│
├── utils/
│   └── filereader_helper.py
│
├── reports/
│   ├── log.html
│   ├── output.xml
│   └── report.html
│
├── results/
│   ├── log.html
│   ├── output.xml
│   └── report.html
│
├── requirements.txt
├── README.md
└── .gitignore

Features
REST API automation using Robot Framework
Reusable API keywords
Session management support
Data-driven testing using CSV and JSON
Organized modular framework
Automated reporting
End-to-end booking workflow testing