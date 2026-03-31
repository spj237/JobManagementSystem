<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>JOBM welcome page</title>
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
	<main>
		<div
			class="bg-[url('../images/bg-1.jpg')] bg-cover bg-center h-screen p-10 max-xs:p-7">
			<p class="p-5 "></p>
			<h1
				class="text-[180px] leading-[150px] font-bold max-md:text-[100px] max-md:mt-5 max-md:leading-[100px] max-xs:text-[40px]/20  max-mini:text-[35]/20">
				we're <br> hiring
			</h1>
			<div
				class="max-w-[400px] p-5 rounded-2xl bg-greenish/70 mt-8 text-lg text-blackish">
				join our growing team of passionate professionals we`re on the
				lookout for creative ,driven and talented individuals ready to make
				an impact.whether ypu are a developper, designer,manager,or
				strategist.we want to hea r from you.. lets build the future
				together</div>
		</div>
		<div class="grid place-items-center py-10 px-5">
			<div class="text-center max-w-[800px] ">
				<h2
					class="text-[70px] font-bold border-b-4 inline-block mb-5 border-bluish max-sm:text-[50px] max-xs:text-[30px]">
					our job offers</h2>
				<p></p>
				<p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Sed
					corrupti, deserunt laudantium veritatis eum doloribus perferendis
					placeat? Officiis perferendis, dicta impedit, illo doloremque
					suscipit error ducimus dignissimos beatae mollitia quis tempora
					molestias eligendi! Exercitationem, tempora? Aperiam omnis
					provident ab illum id, doloribus veritatis aut voluptates qui
					cupiditate impedit, fugit fuga!</p>
			</div>
		</div>
		<div
			class="p-20 bg-bluish/25 grid grid-cols-3 gap-5 max-lgs:grid-cols-2 max-lg:grid-cols-1 max-sm:px-10">
			<c:forEach var="offer" items="${listOffers }">
				<div class="p-5 bg-white rounded-lg shadow-2xl px-10 max-xs:p-3">
					<div class="flex gap-5 items-center">
						<div
							class="bg-bluish h-[50px] w-[50px] rounded-full grid place-items-center">
							<img src="${pageContext.request.contextPath}/${offer.image}"
								alt="${offer.title}" class="w-[20px]">
						</div>
						<h3
							class="text-black opacity-100 text-[30px] leading-6 font-semibold capitalize max-xs:text-[22px]">
							${offer.title}</h3>
					</div>
					<p class="text-greenish mt-2 text-[18px]">
						<fmt:formatDate value="${offer.publishedDate}"
							pattern="dd/MM/yyyy" />
					</p>
					<p class="mt-3">${offer.description}</p>
					<c:choose>
						<c:when test="${not empty user}">
							<button type="button"
								onclick="window.location.href='getApplicationForm?offerId=${offer.id}'"
								class="mt-4 bg-bluish rounded-full px-5 py-2 relative text-white before:absolute before:bg-greenish 
						before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white 
						before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center 
						overflow-hidden font-semibold transition-all duration-1000">Apply
								now</button>
						</c:when>
						<c:otherwise>
							<button type="button"
								onclick="window.location.href='getLoginForm?button=apply&offerId=${offer.id}'"
								class="mt-4 bg-bluish rounded-full px-5 py-2 relative text-white before:absolute before:bg-greenish 
						before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white 
						before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center 
						overflow-hidden font-semibold transition-all duration-1000">Apply
								now</button>
						</c:otherwise>
					</c:choose>

				</div>

			</c:forEach>
		</div>
		<div
			class="p-10 flex gap-10 items-center justify-center py-20 max-sm:flex-col">

			<div class=" flex gap-10 ">
				<div
					class="w-[400px] relative max-md:w-[200px] h-[400px] rounded-full bg-greenish max-md:h-[200px]">
					<div
						class="w-[160px] max-md:w-[80px] max-md:h-[80px] left-8 relative after:absolute h-[160px] rounded-full bg-white/35 top-[240px] after:content-['']   after:bg-white/40  after:left-[35px] after:top-2 after:h-full after:w-full after:rounded-full max-md:top-[130px] max-md:left-5 max-md:after:left-[20px]">

					</div>
					<div
						class="w-[400px] max-md:w-[200px] max-md:h-[200px] py-5 max-md:top-[-70px] max-md:left-10 relative leading-none h-[400px] rounded-full bg-white top-[-140px] left-14 border-greenish border grid place-items-center">
						<p class="text-bluish text-[200px] font-bold max-md:text-[100px]">1</p>
						<p
							class="text-center max-w-24 text-[25px] leading-6 max-md:text-[16px]/4">year
							of experience minimum</p>
					</div>
				</div>

				<div class="flex flex-col  gap-2 items-center">
					<p class="w-10 h-10 rounded-full bg-greenish max-md:w-8 max-md:h-8"></p>
					<p class="w-8 h-8 rounded-full bg-bluish max-md:w-6 max-md:h-6"></p>
				</div>
			</div>
			<div>
				<div class="leading-8">
					<p class="text-bluish font-semibold text-[45px] counter"
						target="2000">0</p>
					<p>Java Developpers</p>

				</div>
				<div class="leading-8 mt-4">
					<p class="text-bluish font-semibold text-[45px] counter"
						target="100">0</p>
					<p>ui/ux Designers</p>

				</div>
				<div class="leading-8  mt-4">
					<p class="text-bluish font-semibold text-[45px] counter"
						target="120">0</p>
					<p>Devop Technician</p>

				</div>
			</div>
		</div>
	</main>
	<footer></footer>
	<script src="${pageContext.request.contextPath}/js/offer.js"></script>
</body>
</html>