# Eldermeds

Eldermeds is a Java Servlet/JSP-based web application designed to manage medicine donations efficiently. It provides separate user interfaces for donors, caretakers, and administrators to facilitate the donation process, track inventory, and improve transparency and distribution of donated medicines, thereby supporting better healthcare outcomes.

## Features

- Donor portal to contribute medicines easily.
- Caretaker dashboard to access and manage medicines needed by elders.
- Admin panel for managing and tracking donated medicines.
- Real-time inventory management and visibility.
- Secure connection to MySQL database for data storage.

## Technologies Used

- Java Servlets and JSP
- MySQL Database
- Apache Tomcat Server

## Installation and Setup

1. Clone the repository:
git clone https://github.com/DivyaPatil2004/Eldermeds.git
2. Import the project into your preferred IDE (e.g., Eclipse).
3. Configure the database connection in `src/main/java/com/connection/DBConnection.java`:
- Update the URL, USER, and PASS variables with your MySQL credentials.
4. Ensure MySQL server is running and the `eldermeds` database is set up.
5. Deploy the project on a servlet container like Apache Tomcat.
6. Access the application through your web browser at `http://localhost:8080/Eldermeds/`.

## Usage
- Admins can monitor, manage, and update donated medicine inventory.
- Donors can donate medicines via the donor portal.
- Caretakers can view and manage medicines required by elders through the caretaker dashboard.


## Contribution

Contributions are welcome! Please fork the repository, make your changes, and submit a pull request. For substantial changes, open an issue first to discuss the proposed changes.


Thank you for using Eldermeds! Your support helps improve medicine donation management and healthcare delivery.
