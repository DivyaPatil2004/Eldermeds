<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp?msg=Please login first");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en" class="h-100">
<head>
    <meta charset="UTF-8" />
    <title>ElderMeds</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background-color: #f8f9fa;
        }
        .navbar {
            margin-bottom: 20px;
        }
        .navbar-brand {
            font-weight: 700;
            letter-spacing: 1.5px;
            color: #6610f2 !important;
        }
        .nav-link {
            color: #555 !important;
            transition: color 0.3s ease;
        }
        .nav-link:hover {
            color: #6610f2 !important;
        }
        .btn-logout {
            border-radius: 0.375rem;
            padding: 0.375rem 1rem;
            color: #fff;
            background-color: #dc3545;
            border: none;
            transition: background-color 0.3s ease;
        }
        .btn-logout:hover {
            background-color: #a71d2a;
            color: #fff;
        }
        .card {
            border-radius: 12px;
            transition: transform 0.2s;
        }
        .card:hover {
            transform: scale(1.03);
        }
    </style>
</head>
<body class="d-flex flex-column min-vh-100">
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
    <div class="container">
        <a class="navbar-brand" href="<%=request.getContextPath()%>/index.jsp">ElderMeds</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav align-items-center">
                <li class="nav-item me-3">
                    <a class="nav-link" href="<%=request.getContextPath()%>/dashboard">Dashboard</a>
                </li>
                <li class="nav-item me-3">
                    <a class="nav-link" href="<%=request.getContextPath()%>/common/profile.jsp">Profile</a>
                </li>
                <li class="nav-item">
                    <form action="<%=request.getContextPath()%>/LogoutServlet" method="get" class="d-inline">
                        <button type="submit" class="btn btn-logout">Logout</button>
                    </form>
                </li>
            </ul>
        </div>
    </div>
</nav>

<main class="flex-grow-1 container mt-4">
<!-- Page Content Starts here -->
