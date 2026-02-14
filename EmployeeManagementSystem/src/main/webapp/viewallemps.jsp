<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8" />
            <meta name="viewport" content="width=device-width, initial-scale=1.0" />
            <title>Employee Management System</title>
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css"
                integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw=="
                crossorigin="anonymous" referrerpolicy="no-referrer" />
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

                .container {
                    padding: 15px;
                    max-width: 60%;

                }

                .container h2 {
                    text-align: center;
                }

                table {
                    width: 80%;
                    margin: auto;

                }

                table,
                th,
                td {
                    border: 2px solid black;
                    border-collapse: collapse;
                    padding: 5px;

                }



                td a {
                    text-decoration: none;
                    background-color: cyan;
                    border-radius: 5px;
                    padding: 5px;
                    color: #003366;
                }

                th {
                    background: linear-gradient(90deg, #0f1f3d, #1f3c88);
                    color: #ffffff;
                }

                td {
                    background-color: #f4f7fb;
                    color: #0f172a;
                }

                
                #up {
                    background-color: #1f7aed;
                    color: white;
                }

                #up:hover {
                    background-color: #1259b5;
                }

                
                #del {
                    background-color: #ef4444;
                    color: white;
                }

                #del:hover {
                    background-color: #b91c1c;
                }
            </style>
        </head>

        <body>
            <nav>
                <div class="welcome-bar">
                    <h3>EMPLOYEE MANAGEMENT SYSTEM</h3>
                </div>
                <div class="nav-list">
                    <a href="admin.jsp">Admin</a>
                    <a href="findAll">View All Employees</a>
                    <a href="viewbyid.jsp">View By Id</a>
                    <a href="logout">Logout</a>
                    <a href="aboutus.jsp">About Us</a>
                    <a href="contactus.jsp">Contact Us</a>
                </div>


            </nav>

            <div id="home" class="container">
                <h2>Welcome to the Admin Dashboard!</h2>
                <table>
                    <tr>
                        <th>Id</th>
                        <th>Name</th>
                        <th>Age</th>
                        <th>Email</th>
                        <th>Password</th>
                        <th>Mobile</th>
                        <th>Gender</th>
                        <th>Department</th>
                        <th>Address</th>
                        <th>Update</th>
                        <th>Delete</th>
                    </tr>

                    <c:forEach var="employee" items="${employee}">
                        <tr>
                            <td>${employee.id}</td>
                            <td>${employee.name}</td>
                            <td>${employee.age}</td>
                            <td>${employee.email}</td>
                            <td>${employee.password}</td>
                            <td>${employee.gender}</td>
                            <td>${employee.mobile}</td>
                            <td>${employee.department}</td>
                            <td>${employee.address}</td>
                            <td><a href="update.jsp?id=${employee.id}&name=${employee.name}&age=${employee.age}&email=${employee.email}&password=${employee.password}&gender=${employee.gender}&mobile=${employee.mobile}&department=${employee.department}&address=${employee.address}"
                                    id="up">Update</a></td>
                            <td><a href="delete?id=${employee.id}" id="del"><i class="fa-regular fa-trash-can"></i></a>
                            </td>
                        </tr>
                    </c:forEach>

                </table>
            </div>

            <div id="registration" class="container">

            </div>
            <div id="login" class="container">

            </div>

            <div id="admin" class="section-content">

            </div>

            <div id="about" class="section-content">

            </div>

            <div id="contact" class="section-content">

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