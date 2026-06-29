<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>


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

.my-card {
	padding: 20px;
	background: #ffffff;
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
				<li class="nav-item "><a class="nav-link"
					href="${pageContext.request.contextPath}/home">Home </a></li>
				<c:if test="${empty sessionScope.loggedInEmp}">
					<li class="nav-item"><a class="nav-link"
						href="${pageContext.request.contextPath}/register">Register</a></li>
					<li class="nav-item active"><a class="nav-link"
						href="${pageContext.request.contextPath}/login">Login</a></li>
				</c:if>

				<c:if test="${not empty sessionScope.loggedInEmp}">
					<li class="nav-item"><a class="nav-link"
						href="${pageContext.request.contextPath}/welcome"> Welcome </a></li>
					<li class="nav-item"><a
						class="nav-link text-danger font-weight-bold"
						href="${pageContext.request.contextPath}/logout"> Logout </a></li>
				</c:if>
			</ul>

		</div>
	</nav>


	<!-- End Navbar -->


	<!-- Section Content -->

	<section>
		<div class="container">
			<div class="row">
				<div class="col-md-6 offset-md-3">
					<div class="my-card mt-3">
						<h2 class="text-center ">Login here</h2>

						<c:if test="${not empty successMsg}">
							<div class="alert alert-success text-center">${successMsg}
							</div>
						</c:if>

						<c:if test="${not empty errorMsg}">
			
			
			
			
			
				<div class="alert alert-danger text-center">${errorMsg}</div>
						</c:if>

						<c:if test="${not empty logoutMsg}">
							<div class="container mt-3">
								<div class="alert alert-success text-center">${logoutMsg}
								</div>
							</div>
						</c:if>

						<form action="loginForm" method="post">

							<!-- LogIn field -->
							<div class="form-group">
								<label for="loginId">LoginID</label> <input type="text"
									class="form-control" id="loginIdfield" name="loginId"
									placeholder="Enter here" required>
							</div>

							<!-- Password field -->
							<div class="form-group">
								<label for="password">Password</label> <input type="password"
									class="form-control" id="passwordfield" name="password"
									placeholder="Enter here" required>
							</div>


							<!-- Login button -->
							<div class="container text-center">
								<button class="btn bg-primary text-white ">Login</button>
							</div>

						</form>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- End Section  -->


	<footer class="text-center text-muted mt-5"> © 2026-27
		Employee Web-App | Developed by Radha Mankar </footer>

	<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"
		integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj"
		crossorigin="anonymous"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ho+j7jyWK8fNQe+A12Hb8AhRq26LrZ/JpcUGGOn+Y7RsweNrtN/tE3MoK7ZeZDyx"
		crossorigin="anonymous"></script>

</body>

</html>