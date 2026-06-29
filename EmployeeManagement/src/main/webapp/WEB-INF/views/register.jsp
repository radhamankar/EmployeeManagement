<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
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
	crossorigin="anonymous">

<title>Employee Web-App</title>

<style>

html{
	scrollbar-width:none;
}

::-webkit-scrollbar{
	display:none;
}

body{
	background-color:#f5f5f5;
	padding-top:70px;
	-ms-overflow-style:none;
}

.navbar-nav .nav-link{
	font-size:17px;
}

.navbar-brand{
	font-size:24px;
	font-weight:500;
}

.bg-primary{
	background-color:#3f51b5 !important;
}

html,body{
	height:100%;
	margin:0;
}

body{
	display:flex;
	flex-direction:column;
}

section{
	flex:1;
}

footer{
	background-color:#f8f9fa;
	padding:10px 0;
}

.error-msg{
	color:red;
	font-size:14px;
	margin-top:3px;
}

</style>

</head>

<body>

<!-- Navbar -->

<nav
	class="navbar navbar-expand-lg navbar-dark bg-primary fixed-top">

	<a class="navbar-brand"
		href="${pageContext.request.contextPath}/home">

		Employee Web-App

	</a>

	<button class="navbar-toggler"
		type="button"
		data-toggle="collapse"
		data-target="#navbarSupportedContent">

		<span class="navbar-toggler-icon"></span>

	</button>

	<div class="collapse navbar-collapse"
		id="navbarSupportedContent">

		<ul class="navbar-nav ml-auto text-uppercase">

			<li class="nav-item">
				<a class="nav-link"
					href="${pageContext.request.contextPath}/home">

					Home

				</a>
			</li>

			<c:if test="${empty sessionScope.loggedInEmp}">

				<li class="nav-item active">
					<a class="nav-link"
						href="${pageContext.request.contextPath}/register">

						Register

					</a>
				</li>

				<li class="nav-item">
					<a class="nav-link"
						href="${pageContext.request.contextPath}/login">

						Login

					</a>
				</li>

			</c:if>

			<c:if test="${not empty sessionScope.loggedInEmp}">

				<li class="nav-item">
					<a class="nav-link"
						href="${pageContext.request.contextPath}/home">

						Home

					</a>
				</li>

				<li class="nav-item">
					<a class="nav-link text-danger font-weight-bold"
						href="${pageContext.request.contextPath}/logout">

						Logout

					</a>
				</li>

			</c:if>

		</ul>

	</div>

</nav>

<!-- Registration Section -->

<section>

<div class="container">

<div class="row">

<div class="col-md-8 offset-md-2">

<div class="card mt-2 shadow-sm">

<div class="card-header bg-white py-2">

	<h3 class="text-center mb-0">
		Register Here
	</h3>

</div>

<div class="card-body py-2">

<form action="registerForm" method="post">

<!-- Name -->

<div class="form-group mb-2">

	<label>Name</label>

	<input type="text"
		name="name"
		value="${employee.name}"
		placeholder="Full Name"
		class="form-control form-control-sm">

	<c:forEach items="${errors}" var="err">
		<c:if test="${err.field eq 'name'}">
			<div class="error-msg">
				${err.defaultMessage}
			</div>
		</c:if>
	</c:forEach>

</div>

<!-- DOB & Gender -->

<div class="row">

	<div class="col-md-6">

		<div class="form-group mb-2">

			<label>Date of Birth</label>

			<input type="date"
				name="dob"
				value="${employee.dob}"
				class="form-control form-control-sm">

			<c:forEach items="${errors}" var="err">
				<c:if test="${err.field eq 'dob'}">
					<div class="error-msg">
						${err.defaultMessage}
					</div>
				</c:if>
			</c:forEach>

		</div>

	</div>

	<div class="col-md-6">

		<div class="form-group mb-2">

			<label class="d-block">
				Gender
			</label>

			<div class="pt-1">

				<label class="mr-3">

					<input type="radio"
						name="gender"
						value="Male"
						${employee.gender=='Male'?'checked':''}>

					Male

				</label>

				<label>

					<input type="radio"
						name="gender"
						value="Female"
						${employee.gender=='Female'?'checked':''}>

					Female

				</label>

			</div>

			<c:forEach items="${errors}" var="err">
				<c:if test="${err.field eq 'gender'}">
					<div class="error-msg">
						${err.defaultMessage}
					</div>
				</c:if>
			</c:forEach>

		</div>

	</div>

</div>
<!-- Address -->

<div class="form-group mb-2">

	<label>Address</label>

	<input type="text"
		name="address"
		value="${employee.address}"
		placeholder="Street Address"
		class="form-control form-control-sm">

	<c:forEach items="${errors}" var="err">
		<c:if test="${err.field eq 'address'}">
			<div class="error-msg">
				${err.defaultMessage}
			</div>
		</c:if>
	</c:forEach>

</div>

<!-- City & State -->

<div class="row">

	<div class="col-md-6">

		<div class="form-group mb-2">

			<label>City</label>

			<input type="text"
				name="city"
				value="${employee.city}"
				placeholder="City"
				class="form-control form-control-sm">

			<c:forEach items="${errors}" var="err">
				<c:if test="${err.field eq 'city'}">
					<div class="error-msg">
						${err.defaultMessage}
					</div>
				</c:if>
			</c:forEach>

		</div>

	</div>

	<div class="col-md-6">

		<div class="form-group mb-2">

			<label>State</label>

			<input type="text"
				name="state"
				value="${employee.state}"
				placeholder="State"
				class="form-control form-control-sm">

			<c:forEach items="${errors}" var="err">
				<c:if test="${err.field eq 'state'}">
					<div class="error-msg">
						${err.defaultMessage}
					</div>
				</c:if>
			</c:forEach>

		</div>

	</div>

</div>

<!-- Login ID & Password -->

<div class="row">

	<div class="col-md-6">

		<div class="form-group mb-2">

			<label>Login ID</label>

			<input type="text"
				name="loginId"
				value="${employee.loginId}"
				placeholder="Username"
				class="form-control form-control-sm">

			<c:forEach items="${errors}" var="err">
				<c:if test="${err.field eq 'loginId'}">
					<div class="error-msg">
						${err.defaultMessage}
					</div>
				</c:if>
			</c:forEach>

			<c:if test="${not empty errorMsg}">
				<div class="error-msg">
					${errorMsg}
				</div>
			</c:if>

		</div>

	</div>

	<div class="col-md-6">

		<div class="form-group mb-2">

			<label>Password</label>

			<input type="password"
				name="password"
				placeholder="Password"
				class="form-control form-control-sm">

			<c:forEach items="${errors}" var="err">
				<c:if test="${err.field eq 'password'}">
					<div class="error-msg">
						${err.defaultMessage}
					</div>
				</c:if>
			</c:forEach>

		</div>

	</div>

</div>
<!-- Buttons -->

<div class="text-center mt-3">

	<button type="submit"
		class="btn btn-primary btn-sm px-4">

		Submit

	</button>

	<button type="reset"
		class="btn btn-warning btn-sm px-4">

		Reset

	</button>

</div>

</form>

</div>

</div>

</div>

</div>

</div>

</section>

<!-- Footer -->

<footer class="text-center text-muted mt-5">

	© 2026-27 Employee Web-App | Developed by Radha Mankar

</footer>

<!-- Bootstrap JS -->

<script
	src="https://code.jquery.com/jquery-3.5.1.slim.min.js"
	crossorigin="anonymous">
</script>

<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/js/bootstrap.bundle.min.js"
	crossorigin="anonymous">
</script>

</body>

</html>