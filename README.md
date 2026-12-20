# Violet Online Shop

**ASP.NET Web Forms E-Commerce Web Application**

## Project Introduction

Violet Online Shop is a web-based e-commerce application developed using ASP.NET Web Forms and C#.

I started with a free e-commerce website template and customised and modified its existing design and code to develop the application according to my requirements.

The application includes separate administrator and customer access, authentication, product management, shopping cart functionality, order processing and payment integration using a separate WCF Bank Service.

## Project Features

### 1. User Authentication
- Customer registration and login.
- Separate administrator login.
- Role-based access.
- Session management.

### 2. Administrator Module
- Product category management.
- Adding and managing products.
- Updating product details and prices.
- Managing product images.
- Maintaining stock quantities.

### 3. Customer Module
- Browse product categories.
- View products with images and prices.
- Add products to the shopping cart.
- Update product quantities.
- Remove products from the cart.

### 4. Shopping Cart and Order Management
- Shopping cart management.
- Subtotal and total calculation.
- Order confirmation.
- Order record management.
- Order status tracking.
- My Orders section.

### 5. WCF Bank Service Integration

A separate Windows Communication Foundation (WCF) Bank Service was integrated with the e-commerce application.

The payment workflow includes:
- Balance validation.
- Payment processing through the bank service.
- Product stock availability checks.
- Updating product stock after successful payment.
- Updating order status following payment processing.

## Technology Stack

- **Frontend:** HTML, CSS
- **Backend:** C#
- **Framework:** ASP.NET Web Forms
- **Database:** Microsoft SQL Server LocalDB
- **Database Connectivity:** ADO.NET
- **Service Integration:** Windows Communication Foundation (WCF)
- **IDE:** Microsoft Visual Studio 2019

## Database Management

Microsoft SQL Server LocalDB is used to store and manage application data.

The database supports:
- User and administrator information.
- Product categories and product details.
- Login credentials and access roles.
- Shopping cart and billing information.
- Customer account details.
- Order records and order status.

ADO.NET is used for database connectivity and data operations.

## Development Challenges

During development, I worked on several technical areas:

- Resolving database connectivity and SQL query issues.
- Maintaining session information across pages.
- Implementing category-based product display.
- Handling shopping cart calculations.
- Managing order records.
- Integrating the WCF Bank Service.
- Debugging and testing application functionality.

## Key Learning Outcomes

Developing this project helped me gain practical experience in:

- ASP.NET Web Forms development.
- C# programming.
- SQL Server database connectivity.
- CRUD operations using ADO.NET.
- User authentication and session management.
- Data binding using ASP.NET controls.
- Shopping cart and order processing.
- WCF service integration.
- Application debugging and problem-solving.

## Project Details

| Detail | Description |
|---|---|
| Project Name | Violet Online Shop |
| Project Domain | E-Commerce |
| Application Type | Web Application |
| Development Environment | Visual Studio 2019 |
| Backend Language | C# |
| Database | SQL Server LocalDB |
| Database Connectivity | ADO.NET |
| Service Integration | WCF |

## Conclusion

Violet Online Shop has been an important project in my web development journey.

Developing this application helped me understand how frontend design, backend programming, database management and service integration work together to create an e-commerce application.

It also provided practical experience in developing application modules, connecting databases, integrating services and solving technical problems.
## Project Screenshots

![Home](TEMPLATE/Pic/home.png)
![Products](TEMPLATE/Pic/products.jpeg)
![Categories](TEMPLATE/Pic/categories.jpeg)
![Cart](TEMPLATE/Pic/cart.jpeg)
![Order Summary](TEMPLATE/Pic/ordersummary.jpeg)
![Customer Details](TEMPLATE/Pic/CustomerAccountDetails.jpeg)

### Order Summary
![Order Summary](Pic/ordersummary.jpeg)
