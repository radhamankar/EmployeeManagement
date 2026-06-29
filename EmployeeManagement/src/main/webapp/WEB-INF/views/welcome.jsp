<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/css/bootstrap.min.css"
	integrity="sha384-TX8t27EcRE3e/ihU7zmQxVncDAy5uIKz4rEkgIXeMed4M0jlfIDPvg6uqKI2xXr2"
	crossorigin="anonymous">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">


<title>Employee Web-App</title>

<style>
body {
	background-color: #f5f5f5;
}

.navbar-nav .nav-link {
	font-size: 17px;
}

.navbar-brand {
	font-size: 24px;
	font-weight: 500;
}

.bg-primary {
	background-color: #3f51b5 !important;
}

.card {
	border-radius: 10px;
}

html, body {
	height: 100%;
	margin: 0;
}

body {
	display: flex;
	flex-direction: column;
}

section {
	flex: 1;
}

footer {
	background-color: #f8f9fa;
	padding: 10px 0;
}
</style>

</head>

<body>

	<!-- Navbar -->

	<nav class="navbar navbar-expand-lg navbar-dark bg-light bg-primary">

		<a class="navbar-brand" href="${pageContext.request.contextPath}/home">Employee
			Web-App</a>
		<button class="navbar-toggler" type="button" data-toggle="collapse"
			data-target="#navbarSupportedContent"
			aria-controls="navbarSupportedContent" aria-expanded="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>

		<div class="collapse navbar-collapse" id="navbarSupportedContent">
			<ul class="navbar-nav ml-auto text-uppercase">

				<c:if test="${empty sessionScope.loggedInEmp}">
					<li class="nav-item"><a class="nav-link"
						href="${pageContext.request.contextPath}/register">Register</a></li>
					<li class="nav-item"><a class="nav-link"
						href="${pageContext.request.contextPath}/login">Login</a></li>
				</c:if>

				<c:if test="${not empty sessionScope.loggedInEmp}">

    <!-- Home Button -->
    
    <li class="nav-item">
        <a class="btn btn-light btn-sm"
           href="${pageContext.request.contextPath}/home">
            Home
        </a>
    </li>

    <!-- Logout Button -->
    
    <li class="nav-item">
        <a class="btn btn-danger btn-sm ml-2"
           href="${pageContext.request.contextPath}/logout">
            Logout
        </a>
    </li>

</c:if>

		</div>
	</nav>


	<!-- End Navbar -->


	<!-- Section Content -->

	<section class="mt-5">
		<div class="container">
			<div class="row justify-content-center">
				<div class="col-md-6">
					<div class="card shadow-lg">
						<div class="card-body text-center">

							<h2 class="mb-3 text-success">Welcome</h2>

							<h4 class="text-dark">
								Hello, <span class="font-weight-bold text-primary">
									${sessionScope.loggedInEmp.name} </span>
							</h4>

							<p class="mt-3 text-muted">You have successfully logged in to
								the Employee Web Application.</p>

						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	


	<!-- footer -->
	<footer class="text-center text-muted mt-5"> © 2026-27
		Employee Web-App | Developed by Radha Mankar </footer>

	<!-- 	footer End -->

	<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"
		integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj"
		crossorigin="anonymous"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ho+j7jyWK8fNQe+A12Hb8AhRq26LrZ/JpcUGGOn+Y7RsweNrtN/tE3MoK7ZeZDyx"
		crossorigin="anonymous"></script>

</body>

</html>