<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8" />
            <meta name="viewport" content="width=device-width, initial-scale=1.0" />
            <title>Employee Management System</title>
            <style>
                * {
                    margin: 0;
                    padding: 0;
                    box-sizing: border-box;
                    font-family: Arial, sans-serif;
                }

                body {
                    background-size: cover;
                    background-position: center;
                    background-repeat: no-repeat;
                    min-height: 100vh;
                    padding-top: 150px;
                    transition: background-image 0.5s ease;
                }

                .welcome-bar h3 {
                    color: white;
                    font-size: 22px;
                    letter-spacing: 1px;
                }

                nav {
                    position: fixed;
                    top: 0;
                    width: 100%;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    padding: 15px 30px;
                    z-index: 999;
                    background: rgba(0, 0, 0, 0.65);
                    backdrop-filter: blur(8px);
                    border-bottom: 1px solid rgba(255, 255, 255, 0.2);
                }

                nav-list a {
                    color: #1f2937;

                }

                .nav-list a:hover {
                    color: #0ea5e9;

                }

                .nav-list {
                    display: flex;
                    gap: 25px;

                }


                nav a {
                    color: white;
                    text-decoration: none;
                    font-weight: bold;
                    font-size: 18px;
                    cursor: pointer;
                }

                nav a:hover {
                    text-decoration: none;
                    color: bisque;
                }

                .container,
                .section-content,
                .home-content {
                    max-width: 500px;
                    margin: 30px auto;
                    backdrop-filter: blur(5px);
                    background: rgba(255, 255, 255, 0.6);
                    padding: 30px;
                    border-radius: 15px;
                    display: none;
                    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
                }

                .home-content:hover {
                    text-decoration: none;
                    color: black;
                }


                form {
                    display: flex;
                    flex-direction: column;
                }

                label {
                    margin-top: 12px;
                    font-weight: bold;
                }

                input,
                select,
                textarea {
                    padding: 10px;
                    margin-top: 5px;
                    border: 1px solid #aaa;
                    border-radius: 5px;
                }

                .gender {
                    display: flex;
                    justify-content: space-around;
                    margin-top: 5px;
                }

                .gender label {
                    font-weight: normal;
                }

                button {
                    margin-top: 20px;
                    padding: 12px;
                    background-color: lightblue;
                    color: white;
                    border: none;
                    border-radius: 25px;
                    font-size: 16px;
                    cursor: pointer;
                    transition: background-color 0.3s ease;
                }

                button:hover {
                    background-color: #005f9e;
                }

                .home-content {
                    text-align: center;
                    font-size: 24px;
                    font-weight: bold;
                    color: darkslategray;
                }
            </style>
        </head>

        <body>
            <nav>
                <div class="welcome-bar">
                    <h3>EMPLOYEE MANAGEMENT SYSTEM</h3>
                </div>
                <div class="nav-list">
                    <a href="index.jsp">Home</a>
                    <a href="register.jsp">Registration</a>
                    <a href="login.jsp">Login</a>
                    <a href="aboutus.jsp">About Us</a>
                    <a href="contactus.jsp">Contact Us</a>
                </div>

            </nav>

            <div id="home" class="container">
                <c:if test="${requestScope.status!=null}">
                    <c:out value="${requestScope.status}" />
                </c:if>
                <form action="login" method="post">
                    <h1 style="text-align: center;">Login Page</h1>
                    <label for="loginEmail">Email</label>
                    <input type="email" name="email" required />

                    <label for="loginPassword">Password</label>
                    <input type="password" name="password" required />

                    <button type="submit">Login</button>
                </form>
            </div>
            <div id="registration" class="container">

            </div>
            <div id="login" class="container">

            </div>

            <div id="admin" class="section-content">
                <h2>Admin Panel</h2>
                <p>Welcome, Administrator! Here you can manage employee records, approvals, and system settings.</p>
            </div>

            <div id="about" class="section-content">
                <h2>About Us</h2>
                <p>We are a leading HR and employee management solution provider. Our mission is to simplify workforce
                    management using modern technologies.</p>
            </div>

            <div id="contact" class="section-content">
                <h2>Contact Us</h2>
                <p>Email: anand@codegnan.com<br>Phone: +91 8977544170<br>Address: Mogalrajpuram Bus Stand,Codegnan
                    Destination <br>Vijayawada, India</p>
            </div>

            <script>
                function showSection(sectionId) {
                    const sections = ['home', 'registration', 'login', 'admin', 'about', 'contact'];
                    const backgrounds = {
                        home: 'url("assets/office-6755544.png")',
                        registration: 'url("assets/office-6755544.png")',
                        login: 'url("assets/office-6755544.png")',
                        admin: 'url("assets/office-6755544.png")',
                        about: 'url("assets/office-6755544.png")',
                        contact: 'url("assets/office-6755544.png")',
                    };

                    sections.forEach(id => {
                        document.getElementById(id).style.display = (id === sectionId) ? 'block' : 'none';
                    });

                    document.body.style.backgroundImage = backgrounds[sectionId] || '';
                }

                showSection('home');
            </script>

        </body>

        </html>