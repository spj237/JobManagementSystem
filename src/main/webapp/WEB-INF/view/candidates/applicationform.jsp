<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.time.LocalDate"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JOBM application form</title>
<link rel="icon"
	href="${pageContext.request.contextPath}/images/favicon.png">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/output.css">

</head>

<body>
	<header class="">
		<nav
			class="bg-white/60 fixed flex justify-between w-full items-center px-8 py-4 backdrop-blur-md z-[100]">
			<a href="${pageContext.request.contextPath}/loadOffers"> <img
				src="images/logo-header.png" alt="job" class="w-[100px]">
			</a>
			<ul class="flex gap-4 items-center">
				<a href="${pageContext.request.contextPath}/loadOffers"
					class="inline-block border-b-2 border-greenish text-greenish max-sm:hidden">
					<li>offers</li>
				</a>
				<c:choose>
					<c:when test="${not empty user}">
						<a href="${pageContext.request.contextPath}/boardValidation"
							class="inline-block hover:border-b-2 border-greenish hover:text-greenish  max-sm:hidden">
							<li>my board</li>
						</a>
					</c:when>
					<c:otherwise>
						<a href="${pageContext.request.contextPath}/getLoginForm?button=myBoard"
							class="inline-block hover:border-b-2 border-greenish hover:text-greenish  max-sm:hidden">
							<li>my board</li>
						</a>
					</c:otherwise>
				</c:choose>

				<img src="${pageContext.request.contextPath}/images/menu@2.png"
					alt="menu" class="hidden max-sm:block open">
				<c:choose>
					<c:when test="${not empty user}">
						<button type="button" onclick="window.location.href='logout'"
							class=" bg-bluish rounded-full px-5 py-2 relative text-white before:absolute before:bg-greenish 
					before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white 
					before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden
					 font-semibold transition-all duration-1000">LOGOUT
						</button>
					</c:when>
					<c:otherwise>
						<button type="button"
							onclick="window.location.href='${pageContext.request.contextPath}/getStarted'"
							class=" bg-bluish rounded-full px-5 py-2 relative text-white before:absolute before:bg-greenish 
					before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white 
					before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden
					 font-semibold transition-all duration-1000">GET
							STARTED</button>
					</c:otherwise>
				</c:choose>

			</ul>
		</nav>
		<div
			class="border-4 fixed translate-y-[105%] right-0 flex flex-col gap-3 translate-x-[-100%] h-0 overflow-hidden menu transition-[height] duration-500">
			<a href="${pageContext.request.contextPath}/loadOffers
				class="inline-block border-b-2 border-greenish text-greenish ">
				<li>offers</li>
			</a> <c:choose>
					<c:when test="${not empty user}">
						<a href="${pageContext.request.contextPath}/boardValidation"
							class="inline-block hover:border-b-2 border-greenish hover:text-greenish  ">
							<li>my board</li>
						</a>
					</c:when>
					<c:otherwise>
						<a href="${pageContext.request.contextPath}/getLoginForm?button=myBoard"
							class="inline-block hover:border-b-2 border-greenish hover:text-greenish  ">
							<li>my board</li>
						</a>
					</c:otherwise>
				</c:choose>
		</div>
	</header>
	<main class="grid place-items-center w-full h-screen">
		<div
			class="bg-greenish shadow-2xl px-5 py-10 max-w-[600px] w-full rounded-xl  overflow-hidden">
			<form
				action="${pageContext.request.contextPath}/applicationServlet?offerId=${param.offerId}&offerTitle=${param.offerTitle}"
				class="flex flex-col text-[20px] gap-5 w-full">
				<input type="hidden" value="${param.offerId}" name="offerId"
					class="w-[70%] outline-bluish px-2">
				<div class="flex justify-between gap-4">
					<label for="" class="">Applied for</label> <input type="text"
						value="${param.offerTitle }" name="offerTitle"
						class="w-[70%] outline-bluish px-2" readonly>
				</div>
				<div class="flex justify-between gap-4">
					<label for="cv">cv_url</label> <input type="text" value=""
						name="cvUrl" id="cv" class="w-[70%] outline-bluish px-2"
						placeholder="link to you Cv" required>
				</div>
				<c:if test="${not empty required }">
					<p class="text-red-500 text-[18px]">*obligatory</p>
				</c:if>
				<div class="flex justify-between gap-4">
					<label for="applicationDate">Application Date</label> <input
						type="date" value="${LocalDate.now().toString()}"
						name="applicationDate" id="applicationDate"
						class="w-[70%] outline-bluish px-2" readonly>
				</div>
				<button type="submit"
					class="mt-4 bg-white  rounded-full px-5 py-2 relative text-bluish hover:text-white font-semibold before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full  before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden transition-all duration-1000">submit
				</button>
			</form>
		</div>

	</main>
	<script src="${pageContext.request.contextPath}/js/offer.js"></script>
</body>
</html>