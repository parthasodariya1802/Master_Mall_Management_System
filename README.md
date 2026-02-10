# Mall Management System

A comprehensive Java-based Mall Management System with Swing GUI for managing products, inventory, billing, and sales reports.

## Features

- **User Authentication**: Login system with Admin and Cashier roles
- **Product Management**: Add, view, update, and delete products
- **Stock Management**: View and update product inventory
- **Billing System**: Generate bills for customers with cart functionality
- **Sales Reports**: View sales reports with date filtering
- **Database Integration**: MySQL database for data persistence

## Requirements

- Java JDK 8 or higher
- MySQL Server (XAMPP recommended)
- MySQL Connector/J (included in `lib/` folder)

## Database Setup

1. Start MySQL server (XAMPP or standalone)
2. Run the SQL script to create database and tables:
   ```sql
   source database_schema.sql
   ```
   Or manually execute the SQL commands from `database_schema.sql`

3. Default credentials:
   - **Admin**: username: `admin`, password: `admin`
   - **Cashier**: username: `cashier`, password: `cashier`

## Configuration

Update database connection settings in `src/com/mall/management/config/DBConnection.java` if needed:
- Default: `localhost:3306`
- Database: `mall_db`
- Username: `root`
- Password: (blank for XAMPP default)

## Compilation and Execution

### Compile:
```bash
javac -cp "lib/mysql-connector-j-9.6.0.jar" -d bin src/com/mall/management/**/*.java
```

### Run:
```bash
java -cp "bin;lib/mysql-connector-j-9.6.0.jar" com.mall.management.Main
```

## Project Structure

```
MallManagementSystem/
├── src/
│   └── com/mall/management/
│       ├── Main.java                 # Entry point
│       ├── config/
│       │   └── DBConnection.java     # Database connection
│       ├── dao/
│       │   ├── UserDAO.java          # User operations
│       │   ├── ProductDAO.java       # Product operations
│       │   └── BillDAO.java          # Billing operations
│       ├── model/
│       │   ├── User.java             # User model
│       │   ├── Product.java          # Product model
│       │   └── Bill.java             # Bill model
│       ├── ui/
│       │   ├── LoginFrame.java       # Login window
│       │   ├── AdminDashboard.java   # Admin dashboard
│       │   ├── DashboardFrame.java   # Cashier dashboard
│       │   ├── ProductFrame.java     # Add product form
│       │   ├── StockFrame.java       # Stock management
│       │   ├── BillingFrame.java     # Billing system
│       │   └── ReportFrame.java      # Sales reports
│       └── util/
│           └── Constants.java        # Constants
├── lib/
│   └── mysql-connector-j-9.6.0.jar  # MySQL JDBC driver
├── database_schema.sql               # Database schema
└── README.md                         # This file
```

## Usage

1. **Login**: Use admin or cashier credentials
2. **Admin Functions**:
   - Add new products
   - View/Update stock
   - View sales reports
3. **Cashier Functions**:
   - Generate bills
   - View sales reports

## Notes

- Make sure MySQL server is running before starting the application
- The application will automatically create database connection on startup
- All transactions are saved to the database

## License

This project is for educational purposes.
