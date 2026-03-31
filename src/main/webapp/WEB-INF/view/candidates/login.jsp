<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JOBM login page</title>
<link rel="icon"
	href="${pageContext.request.contextPath}/images/favicon.png">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/output.css">
</head>
<body>
	<main class="h-full">
		<div class="p-3 flex items-center h-screen justify-center">

			<div
				class="w-[800px] max-min:max-w-[400px] max-mid:w-[700px] border max-min:h-[600px]  h-[500px] shade shadow-2xl rounded-lg overflow-hidden relative">

				<p
					class="max-min:hidden relative z-50 text-white text-3xl/6 max-w-[160px] top-[40%] translate-y-[-50%] left-[70%] text-center psign transition-all duration-500 delay-300">
					welcome back <span class="text-lg/4">we miss you.lets continue
						where we ended</span>
				</p>
				<div
					class="max-min:hidden  h-full w-full absolute  z-30 transition-all clippart duration-500 clipright delay-500 ">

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
					<div class="p-7 w-[50%] sign max-min:w-full">
						<form action="${pageContext.request.contextPath}/login?offerId=${param.offerId}"
							method="post" class="flex flex-col gap-4 justify-center  h-full">
							<input type="hidden" name="source"
										value="${param.source}"
										class=" placeholder:text-black  pb-1 focus:outline-none  translate-x-0 transition-all duration-500 delay-500"
										 >
							<c:choose>
								<c:when test="${not empty candidate }">
									<input type="email" placeholder="Email"
										value="${candidate.email}"
										class="border-b placeholder:text-black border-black pb-1 focus:outline-none  translate-x-0 transition-all duration-500 delay-500"
										name="email" required>
									<input type="password" placeholder="Password" value="${candidate.password }"
										class="border-b placeholder:text-black border-black pb-1 focus:outline-none  translate-x-0 transition-all delay-500 duration-500"
										name="password" required>
								</c:when>
								<c:otherwise>
									<input type="email" placeholder="Email"
										class="border-b placeholder:text-black border-black pb-1 focus:outline-none  translate-x-0 transition-all duration-500 delay-500"
										name="email" required>
									<input type="password" placeholder="Password"
										class="border-b placeholder:text-black border-black pb-1 focus:outline-none  translate-x-0 transition-all delay-500 duration-500"
										name="password" required>
								</c:otherwise>
							</c:choose>


							<button type="submit"
								class="mt-4 bg-greenish rounded-full px-5 py-2 relative text-white before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] delay-500 before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-500">login
							</button>
							<p class="text-bluish  hover:underline cursor-pointer">forgot password</p>
							<p class="text-red-500">${invalid }</p>
							<p class="text-red-500">${fill }</p>
							<p class="text-center transition-all duration-500 delay-500" >
								Don't have an account yet. <span
									class="text-bluish  hover:underline cursor-pointer"
									onclick="window.location.href='getSignupForm'">signup</span>
							</p>
						</form>
						<div
							class="absolute top-[20px] transition-opacity delay-500 duration-300 left-0 right-0 m-auto text-center text-bluish text-[40px] w-[250px] wel1 hidden max-min:block">
							welcome Back to JOBM</div>

					</div>

				</div>
			</div>
		</div>
	</main>
</body>
</html>