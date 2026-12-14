# WanderWise--WebApplication
Travel Planning and Consultant Web Application

# ✈️ WanderWise – Travel Planning and Consultant Web Application

**Plan Smarter. Travel Better. Explore More.**

WanderWise is a Java-based web application designed to make travel planning easier and more convenient. It allows users to create personalized travel plans by entering their destination, travel duration, number of travellers, budget and preferred travel type.

The application processes the submitted details, generates a travel plan with an estimated cost and stores the travel information in an Oracle database.

---

## 🌍 Project Overview

Planning a trip involves considering several factors, including destination, budget, duration and travel preferences.

WanderWise provides a simple and user-friendly platform where users can enter their travel requirements and receive a summarized travel plan.

The main objective of this project is to simplify the travel planning process through a web-based application.

## ✨ Features

- **User Authentication:** Session-based user access.
- **Travel Planning:** Create personalized travel plans.
- **Destination Selection:** Enter your preferred travel destination.
- **Traveller Management:** Specify the number of travellers.
- **Trip Duration:** Select the number of days for your trip.
- **Budget Management:** Enter your total travel budget.
- **Travel Preferences:** Choose from Adventure, Family, Relaxation and Sightseeing.
- **Cost Estimation:** Generate an estimated travel cost based on travel details.
- **Database Integration:** Store travel plan information using Oracle Database.
- **User Dashboard:** Access travel-related application pages.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Java | Backend development |
| JSP | Dynamic web pages |
| Servlets | Server-side processing |
| HTML5 | Web page structure |
| CSS3 | Styling and responsive design |
| JavaScript | Client-side functionality |
| Oracle Database | Data storage |
| JDBC | Database connectivity |
| Apache Tomcat 10 | Web application server |

## 💻 Development Tools

- Eclipse IDE
- Oracle Database XE
- Apache Tomcat 10
- Oracle JDBC Driver

## ⚙️ Application Workflow

1. User accesses the WanderWise application.
2. User logs in to the application.
3. User opens the travel planning section.
4. User enters destination, number of travellers, trip duration and budget.
5. User selects a preferred travel type.
6. The form submits the information to the Java Servlet.
7. The servlet processes the details and calculates the estimated travel cost.
8. Travel information is stored in the Oracle database.
9. A personalized travel summary is displayed to the user.

## 📂 Project Structure

```text
WanderWise-WebApplication/
│
├── src/
│   └── main/
│       ├── java/
│       │   ├── controller/
│       │   │   └── TravelServlet.java
│       │   └── Connection/
│       │       └── DBConnection.java
│       │
│       └── webapp/
│           ├── index.jsp
│           ├── TravelRequest.html
│           ├── TravelResult.jsp
│           ├── MyBookings.jsp
│           ├── UserDashboard.html
│           │
│           └── WEB-INF/
│               └── lib/
│
└── README.md
```

*Note: The structure above highlights the main project files. Additional authentication, configuration and resource files may also be present.*

## 🚀 How to Run the Project

1. Clone or download this repository.
2. Open Eclipse IDE.
3. Import the project into Eclipse as an existing project.
4. Configure Apache Tomcat 10 as the application server.
5. Configure Oracle Database connectivity.
6. Add the Oracle JDBC driver to the project.
7. Update the database connection details in `DBConnection.java`.
8. Ensure the required database table is created.
9. Run the project on the Tomcat server.
10. Open the application in your browser.

## 🗄️ Database Information

The application uses Oracle Database to store travel plan information.

The `TRAVELPLANS` table stores the following details:

- User Name
- Destination
- Number of Travellers
- Number of Days
- Budget
- Estimated Cost
- Travel Type

## 🎯 Project Objective

The objective of WanderWise is to provide a convenient and user-friendly travel planning experience by combining Java web technologies with database connectivity and dynamic cost estimation.

## 🔮 Future Enhancements

- Integration with real-time travel information.
- Hotel and transportation recommendations.
- Interactive maps and destination suggestions.
- Advanced budget optimization.
- Weather information for selected destinations.

## 👩‍💻 Developed By

**Siddhi Thite**

Computer Engineering Student

GitHub: [@SiddhiThite9](https://github.com/SiddhiThite9)

---

⭐ If you find this project interesting, feel free to explore the repository!
