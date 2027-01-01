# Data Dictionary — Hospital Patient Dashboard

Description of the dataset files stored in the `Dataset/` folder.

## patients.csv

Contains patient demographic, contact, registration, and insurance information.

| Column | Type | Description |
| --- | --- | --- |
| `patient_id` | String | Unique identifier assigned to each patient. |
| `first_name` | String | Patient's first name. |
| `last_name` | String | Patient's last name. |
| `gender` | String | Patient's recorded gender. |
| `date_of_birth` | Date | Patient's date of birth. |
| `contact_number` | String | Patient's contact phone number. |
| `address` | String | Patient's residential address. |
| `registration_date` | Date | Date the patient registered with the hospital. |
| `insurance_provider` | String | Name of the patient's insurance provider. |
| `insurance_number` | String | Patient's insurance policy or membership number. |
| `email` | String | Patient's email address. |

## doctors.csv

Contains information about the hospital's medical staff and their professional details.

| Column | Type | Description |
| --- | --- | --- |
| `doctor_id` | String | Unique identifier assigned to each doctor. |
| `first_name` | String | Doctor's first name. |
| `last_name` | String | Doctor's last name. |
| `specialization` | String | Doctor's medical specialization. |
| `phone_number` | String | Doctor's contact phone number. |
| `years_experience` | Integer | Number of years of professional experience. |
| `hospital_branch` | String | Hospital branch or clinic where the doctor works. |
| `email` | String | Doctor's professional email address. |

## appointments.csv

Contains patient appointment records, including scheduling details and visit status.

| Column | Type | Description |
| --- | --- | --- |
| `appointment_id` | String | Unique identifier assigned to each appointment. |
| `patient_id` | String | Identifier linking the appointment to a patient. |
| `doctor_id` | String | Identifier linking the appointment to a doctor. |
| `appointment_date` | Date | Date of the scheduled appointment. |
| `appointment_time` | Time | Scheduled time of the appointment. |
| `reason_for_visit` | String | Reason or purpose of the patient's visit. |
| `status` | String | Appointment status, such as Scheduled, Completed, Cancelled, or No-show. |

## treatments.csv

Contains information about medical treatments associated with appointments.

| Column | Type | Description |
| --- | --- | --- |
| `treatment_id` | String | Unique identifier assigned to each treatment. |
| `appointment_id` | String | Identifier linking the treatment to an appointment. |
| `treatment_type` | String | Category or type of medical treatment provided. |
| `description` | String | Additional details about the treatment. |
| `cost` | Decimal | Monetary cost associated with the treatment. |
| `treatment_date` | Date | Date the treatment was recorded. |

## billing.csv

Contains billing records and payment information associated with patients and treatments.

| Column | Type | Description |
| --- | --- | --- |
| `bill_id` | String | Unique identifier assigned to each billing record. |
| `patient_id` | String | Identifier linking the bill to a patient. |
| `treatment_id` | String | Identifier linking the bill to a treatment. |
| `bill_date` | Date | Date the billing record was issued. |
| `amount` | Decimal | Amount charged for the treatment or service. |
| `payment_method` | String | Payment method used, such as Insurance. |
| `payment_status` | String | Current payment status, such as Paid, Pending, or Failed. |

---

**Notes:**
- `String` is used for identifiers and phone numbers to preserve their original format.
- `Decimal` is used for monetary values to preserve decimal precision.
- Dates and times should be imported using appropriate Date and Time data types.
- Column data types represent the intended logical types for data analysis and database storage.
