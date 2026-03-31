<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JOBM signup page</title>
<link rel="icon"
	href="${pageContext.request.contextPath}/images/favicon.png">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/output.css">
</head>
<body class="h-screen">
	<main class="h-full">
		<div class="p-3 grid place-items-center h-full">

			<div
				class="w-[800px] max-min:max-w-[400px] max-mid:w-[700px] border max-min:h-[600px]  h-[500px] shade shadow-2xl rounded-lg overflow-hidden relative">
				<p
					class="max-min:hidden absolute z-50 top-[40%] right-[10%] max-w-[130px] text-[40px]/10 text-center translate-y-[-50%]  text-white plog translate-x-[200%] transition-all duration-500 delay-500 ">
					welcome back <span class="text-[14px]/5 inline-block ">we
						miss you.lets continue where we ended</span>
				</p>
				<p
					class="max-min:hidden relative z-50 text-white text-[30px] max-w-[160px] top-[40%] translate-y-[-50%] left-[10%] text-center leading-7 psign transition-all duration-500 delay-300">
					welcome to our page <span class="text-[14px]  leading-[2px]">signup
						and lets get you your dream job</span>
				</p>
				<div
					class="max-min:hidden  h-full w-full absolute  z-30 transition-all clippart duration-500 clip delay-500 ">

					<div
						class="absolute w-[160px] h-[160px] rounded-full bg-white/10 translate-x-[-50%] translate-y-[-50%] ">
					</div>
					<div
						class="absolute bottom-0 w-[160px] h-[160px] rounded-full bg-white/10 translate-x-[-50%] translate-y-[50%] ">
					</div>
					<div
						class="absolute top-0 right-0 w-[160px] h-[160px] rounded-full bg-white/10 translate-x-[50%] translate-y-[-50%] ">
					</div>
					<div
						class="absolute bottom-0 right-0 w-[160px] h-[160px] rounded-full bg-white/10 translate-x-[50%] translate-y-[50%] ">
					</div>
				</div>
				<div
					class="w-full  absolute top-0 h-full z-20 flex justify-between max-min:justify-center max-min:flex-col">
					<div class="p-7 w-[50%] log   max-min:w-full "></div>
					<div class="p-7 w-[50%] sign max-min:w-full">
						<form action="${pageContext.request.contextPath}/signup"
							method="post" class="flex flex-col gap-4 justify-center  h-full">
							<c:choose>
								<c:when test="${not empty candidate }">
									<input type="text" placeholder="Username"
										class="border-b placeholder:text-black border-black pb-1 delay-500 focus:outline-none focus:inset-0 mt-10 transition-all duration-500"
										name="username" value="${candidate.name}" required>
									<input type="email" placeholder="Email"
										class="border-b placeholder:text-black border-black pb-1 focus:outline-none transition-all duration-500 delay-500"
										name="email" value="${candidate.email}"  required>
										<p class="text-red-500">${use}</p>
									<input type="password" placeholder="Password" value="${candidate.password}" 
										class="border-b placeholder:text-black border-black pb-1 focus:outline-none transition-all duration-500 delay-500"
										name="password" required>
									<p class="text-red-500">${error1}</p>
								</c:when>
								<c:otherwise>
									<input type="text" placeholder="Username"
										class="border-b placeholder:text-black border-black pb-1 delay-500 focus:outline-none focus:inset-0 mt-10 transition-all duration-500"
										name="username" required>
									<input type="email" placeholder="Email"
										class="border-b placeholder:text-black border-black pb-1 focus:outline-none transition-all duration-500 delay-500"
										name="email" required>
									<input type="password" placeholder="Password"
										class="border-b placeholder:text-black border-black pb-1 focus:outline-none transition-all duration-500 delay-500"
										name="password" required>
									<p class="text-red-500">${error1}</p>
								</c:otherwise>
							</c:choose>

							<button type="submit"
								class="mt-4 bg-bluish rounded-full px-5 py-2 relative text-white before:absolute before:bg-greenish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full delay-500 hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 translate-x-0 ">signup
							</button>
							<p class="text-center p transition-all duration-500 delay-500">
								Already have an account. <span
									class="text-greenish logtrigger hover:underline cursor-pointer"
									onclick="window.location.href='getLoginForm'">login</span>
							</p>
						</form>
						<div
							class="absolute top-[30px] transition-opacity delay-500 duration-300 left-0 right-0 m-auto text-center text-greenish text-[40px] w-[250px] wel1 hidden max-min:block">

							welcome to our page</div>
					</div>
				</div>
			</div>
		</div>
	</main>

</body>
</html>