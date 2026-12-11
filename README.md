###### <div align="center">

###### 

###### \# 🏁 KROWN AUTOMOTIVE

###### \### Car Dealership Database Management System

###### 

###### !\[MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge\&logo=mysql\&logoColor=white)

###### !\[SQL](https://img.shields.io/badge/SQL-000000?style=for-the-badge\&logoColor=white)

###### !\[Status](https://img.shields.io/badge/Status-Completed-00C853?style=for-the-badge)

###### 

###### \*Built for performance. Designed for precision.\*

###### 

###### \---

###### 

###### </div>

###### 

###### \## 🏎️ Project Overview

###### 

###### Krown Automotive is a relational database management system

###### developed using MySQL. The application manages multiple

###### car dealerships, vehicle inventories, sales contracts,

###### and lease agreements.

###### 

###### The database features a Ford Mustang-inspired inventory,

###### including Shelby, SVT Cobra, Roush, Saleen, and other

###### performance models.

###### 

###### This project was developed as part of my software

###### development training to demonstrate my understanding

###### of relational databases and SQL.

###### 

###### \## 📊 Project Statistics

###### 

###### | Category | Total |

###### |---|---:|

###### | Dealerships | 5 |

###### | Vehicles | 15 |

###### | Available Vehicles | 12 |

###### | Sold Vehicles | 3 |

###### | Sales Contracts | 3 |

###### | Pending Lease Contracts | 3 |

###### | Database Tables | 5 |

###### | SQL Queries | 7 |

###### 

###### \## ⚙️ Features

###### 

###### \- Manage multiple automotive dealerships.

###### \- Track vehicle inventory using unique VINs.

###### \- Locate vehicles by dealership.

###### \- Search vehicles by make, model, and color.

###### \- Track vehicle sales and customer information.

###### \- Manage lease agreements and monthly payments.

###### \- Filter sales contracts by date range.

###### \- Generate dealership performance reports.

###### \- Maintain referential integrity using foreign keys.

###### \- Recreate and populate the database using one script.

###### 

###### \## 🗄️ Database Architecture

###### 

###### ```mermaid

###### erDiagram

###### &#x20;   DEALERSHIPS ||--o{ INVENTORY : contains

###### &#x20;   VEHICLES ||--o| INVENTORY : assigned\_to

###### &#x20;   DEALERSHIPS ||--o{ SALES\_CONTRACTS : processes

###### &#x20;   VEHICLES ||--o{ SALES\_CONTRACTS : references

###### &#x20;   DEALERSHIPS ||--o{ LEASE\_CONTRACTS : manages

###### &#x20;   VEHICLES ||--o{ LEASE\_CONTRACTS : references

###### ```

###### 

###### \### Database Tables

###### 

###### | Table | Description |

###### |---|---|

###### | dealerships | Stores dealership information |

###### | vehicles | Stores vehicle specifications and prices |

###### | inventory | Connects vehicles to dealerships |

###### | sales\_contracts | Stores completed vehicle sales |

###### | lease\_contracts | Stores vehicle lease agreements |

###### 

###### \## 🔍 SQL Queries

###### 

###### | Query | Description |

###### |---|---|

###### | 01 | Retrieve all dealerships |

###### | 02 | Retrieve vehicles by dealership |

###### | 03 | Find a vehicle by VIN |

###### | 04 | Locate a dealership by vehicle VIN |

###### | 05 | Find dealerships by vehicle type |

###### | 06 | Retrieve sales by dealership and date |

###### | 07 | Generate a dealership performance report |

###### 

###### \## 📈 Interesting Query

###### 

###### One of the most interesting features of this project

###### is the Dealership Performance Report.

###### 

###### This query calculates the number of vehicles sold,

###### total sales revenue, and average sale price for

###### each dealership.

###### 

###### It also uses a LEFT JOIN to include dealerships

###### that have not recorded any sales.

###### 

###### ```sql

###### SELECT dealerships.name AS dealership\_name,

###### &#x20;      COUNT(sales\_contracts.id) AS total\_vehicles\_sold,

###### &#x20;      COALESCE(SUM(sales\_contracts.sale\_price), 0)

###### &#x20;          AS total\_revenue,

###### &#x20;      COALESCE(AVG(sales\_contracts.sale\_price), 0)

###### &#x20;          AS average\_sale\_price

###### FROM dealerships

###### LEFT JOIN sales\_contracts

###### &#x20;   ON dealerships.dealership\_id =

###### &#x20;      sales\_contracts.dealership\_id

###### GROUP BY dealerships.dealership\_id, dealerships.name

###### ORDER BY total\_revenue DESC;

###### ```

###### 

###### \### Sample Performance Results

###### 

###### | Dealership | Vehicles Sold | Revenue |

###### |---|---:|---:|

###### | Shelby Performance | 2 | $98,000 |

###### | Krown Automotive | 1 | $39,500 |

###### | Mustang Motors | 0 | $0 |

###### | Cobra Motors | 0 | $0 |

###### | Dark Horse Performance | 0 | $0 |

###### | \*\*Total\*\* | \*\*3\*\* | \*\*$137,500\*\* |

###### 

###### \## 🛠️ Technologies Used

###### 

###### \- MySQL

###### \- MySQL Workbench

###### \- SQL

###### \- Git

###### \- GitHub

###### \- Mermaid

###### 

###### \## 🧠 Concepts Demonstrated

###### 

###### \- Relational database design

###### \- Primary keys

###### \- Foreign keys

###### \- Referential integrity

###### \- Data Definition Language (DDL)

###### \- Data Manipulation Language (DML)

###### \- Aggregate functions

###### \- Table joins

###### \- Conditional filtering

###### \- Grouping and sorting

###### \- Database initialization

###### 

###### \## 📁 Project Structure

###### 

###### ```text

###### CarDealershipDatabase/

###### │

###### ├── CarDealershipDatabase.sql

###### ├── 01\_get\_all\_dealerships.sql

###### ├── 02\_get\_vehicles\_by\_dealership.sql

###### ├── 03\_find\_vehicle\_by\_vin.sql

###### ├── 04\_find\_dealership\_by\_vin.sql

###### ├── 05\_find\_dealerships\_by\_vehicle\_type.sql

###### ├── 06\_get\_sales\_by\_dealership.sql

###### ├── 07\_dealership\_performance.sql

###### └── README.md

###### ```

###### 

###### \## 🚀 Getting Started

###### 

###### 1\. Clone this repository.

###### 2\. Open MySQL Workbench.

###### 3\. Connect to your MySQL server.

###### 4\. Open CarDealershipDatabase.sql.

###### 5\. Execute the entire database setup script.

###### 6\. Refresh the Schemas panel.

###### 7\. Open and execute any of the individual query files.

###### 

###### > \*\*Warning:\*\* Running the database setup script

###### > will delete and recreate the car\_dealership database.

###### 

###### \## 🔮 Future Improvements

###### 

###### \- Develop a Java application connected to MySQL.

###### \- Implement customer management.

###### \- Add vehicle maintenance records.

###### \- Create automated inventory updates.

###### \- Develop an interactive dealership dashboard.

###### \- Implement transaction management.

###### 

###### \## 📝 Disclaimer

###### 

###### All dealerships, customer records, VINs, vehicle prices,

###### and financial information are fictional or illustrative

###### and are intended for educational purposes.

###### 

###### \---

###### 

###### <div align="center">

###### 

###### \### KROWN AUTOMOTIVE

###### 

###### \*\*Performance. Precision. Innovation.\*\*

###### 

###### Developed by Nigel

###### 

###### !\[Made with SQL](https://img.shields.io/badge/Made%20with-SQL-4479A1?style=flat-square)

###### 

###### </div>



