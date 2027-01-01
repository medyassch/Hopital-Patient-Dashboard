# Hospital Patient Dashboard — Power BI

An interactive Power BI dashboard for hospital activity monitoring, built from patient, appointment, doctor, treatment and billing data, with a SQL database layer and a documented dataset.

![Dashboard overview](Screenshots/dashboard.jfif)

## Project overview

The goal of this project is to turn raw hospital operational data into a clear reporting tool that helps follow patient activity, appointments, medical staff workload, treatments and billing in one place.

The workflow is organised in three layers:

1. **Dataset** — the source data, split into five CSV files (patients, doctors, appointments, treatments, billing).
2. **SQL** — a relational database script that structures and stores the hospital data.
3. **Power BI** — data preparation in Power Query, indicators built with DAX measures, and interactive visualisation in the dashboard.

## Technologies used

| Technology | Purpose |
| --- | --- |
| Power BI | Interactive dashboard and reporting |
| Power Query | Data preparation, cleaning and transformation |
| DAX | Calculated measures and indicators |
| SQL | Relational database structure and queries |

## Repository structure

```
Hospital-Patient-Dashboard/
│
├── Dataset/
│   ├── patients.csv
│   ├── doctors.csv
│   ├── appointments.csv
│   ├── treatments.csv
│   └── billing.csv
│
├── SQL/
│   └── hospital_database.sql
│
├── PowerBI/
│   └── Hospital Dashboard.pbix
│
├── Screenshots/
│   └── dashboard.jfif
│
├── Documentation/
│   └── Data_Dictionary.md
│
└── README.md
```

## Dataset

The source data is stored in the `Dataset/` folder, one CSV file per data domain:

| File | Content |
| --- | --- |
| `patients.csv` | Patient records and profiles |
| `doctors.csv` | Medical staff involved in care |
| `appointments.csv` | Scheduled visits and their follow-up |
| `treatments.csv` | Treatments delivered to patients |
| `billing.csv` | Invoicing and payment follow-up |

The fields of each file are described in the [data dictionary](Documentation/Data_Dictionary.md).

## SQL database

`SQL/hospital_database.sql` contains the relational database structure for the hospital data, organising the five domains (patients, doctors, appointments, treatments, billing) into linked tables that can be queried and connected to Power BI.

## Power BI dashboard

`PowerBI/Hospital Dashboard.pbix` is the interactive report. Data is prepared and transformed in **Power Query**, indicators are created with **DAX** measures, and the visuals allow exploring:

- Overall hospital activity at a glance
- Patient and appointment follow-up
- Doctor activity and workload
- Treatment activity
- Billing indicators

A preview of the dashboard is available in `Screenshots/dashboard.jfif`.

## Documentation

- [Data dictionary](Documentation/Data_Dictionary.md) — description of the dataset files and their fields.

## How to explore the project

1. Browse the source data in the `Dataset/` folder.
2. Run `SQL/hospital_database.sql` in your SQL database to create the hospital database structure.
3. Open `PowerBI/Hospital Dashboard.pbix` with **Power BI Desktop** to explore the interactive dashboard.
4. Check `Screenshots/dashboard.jfif` for a quick preview without opening the report.

## Author

**Mohamed Yassine Chalbat**

Data Analyst | BI Developer | Applied AI

- GitHub: https://github.com/medyassch
- LinkedIn: https://www.linkedin.com/in/mohamed-yassine-chalbat/
