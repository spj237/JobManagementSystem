<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ page import="java.time.LocalDate" %>
		<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
			<!DOCTYPE html>
			<html>

			<head>
				<meta charset="UTF-8">
				<title>JOBM dashoard</title>
				<link rel="icon" href="${pageContext.request.contextPath}/images/favicon.png">
				<link rel="stylesheet" href="${pageContext.request.contextPath}/css/output.css">
			</head>

			<body>
				<c:set var="add" value="${added}"></c:set>
				<header class="">
					<nav
						class="bg-white/60 fixed flex justify-between  items-center px-8 py-4 backdrop-blur-md z-[100] w-[80%] right-0">
						<a href="${pageContext.request.contextPath}/view/candidates/offer.jsp">
							<img src="${pageContext.request.contextPath}/images/logo-header.png" alt="job"
								class="w-[100px]">
						</a>
						<ul class="flex gap-4 items-center">
							<a href="" onclick="window.location.href='loadOffers'"
								class="inline-block hover:border-b-2 border-greenish hover:text-greenish  max-sm:hidden">
								<li>offers</li>
							</a>

							<img src="${pageContext.request.contextPath}/images/menu@2.png" alt="menu"
								class="hidden max-sm:block open">
							<button type="button" onclick="window.location.href='logout'"
								class=" bg-bluish rounded-full px-5 py-2 relative text-white before:absolute before:bg-greenish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000">logout</button>
						</ul>
					</nav>
					<!-- <div
            class="border-4 fixed translate-y-[105%] right-0 flex flex-col gap-3 translate-x-[-100%] h-0 overflow-hidden menu transition-[height] duration-500">
            <a href="" class="inline-block border-b-2 border-greenish text-greenish ">
                <li>offers</li>
            </a>
            <a href="" class="inline-block hover:border-b-2 border-greenish hover:text-greenish  ">
                <li>my applications</li>
            </a>
        </div> -->
				</header>
				<main>
					<div class="h-screen">
						<div
							class="h-screen w-[20%] bg-greenish fixed rounded-e-xl outline-none border-none overflow-y-scroll z-50">
							<div class="grid place-items-center pt-10">
								<div class="w-[100px] h-[100px] rounded-full bg-bluish grid place-items-center">
									<div class="w-[90px] h-[90px] rounded-full bg-white"></div>
								</div>
								<p class="text-[20px]">MR/MRS ${user.name}</p>
								<p>welcome ${user.name}</p>
								<div class="mt-5 text-black w-full">
									<ul class="capitalize flex flex-col gap-3 menuul">
										<li class="pl-6">
											<div class="flex px-4 rounded-s-full bg-white items-center gap-4 py-2">
												<img src="${pageContext.request.contextPath}/images/stats.svg"
													alt="stat" class="w-[20px]">
												<p>Applied for</p>
											</div>
										</li>

										<li class="pl-6">
											<div
												class="flex rounded-s-full items-center hover:bg-white px-4 py-2 gap-4 notification ">
												<img src="${pageContext.request.contextPath}/images/notifications.svg"
													alt="" class="w-[20px]">
												<p
													class="after:content-['\02c5'] after:absolute relative after:right-0  w-full">
													notificationss</p>
											</div>
											
										</li>
										<li class="pl-6">
											<div
												class="flex rounded-s-full items-center hover:bg-white px-4 py-2 gap-4">
												<img src="${pageContext.request.contextPath}/images/comments.svg" alt=""
													class="w-[20px]">
												<p> comments</p>
											</div>
										</li>
										<li class="pl-6">
											<div
												class="flex rounded-s-full items-center hover:bg-white px-4 py-2 gap-4">
												<img src="${pageContext.request.contextPath}/images/calendar.svg" alt=""
													class="w-[20px]">
												<p> change password</p>
											</div>
										</li>
										<li class="pl-6">
											<div
												class="flex rounded-s-full items-center hover:bg-white px-4 py-2 gap-4">
												<img src="${pageContext.request.contextPath}/images/folder.svg" alt=""
													class="w-[20px]">
												<p> update cv</p>
											</div>
										</li>
									</ul>
								</div>
							</div>
						</div>
						<div class="pt-[80px] relative h-full z-10">

							<div
								class="mt-[200px] ml-[200px] absolute    right-0 w-[80%]  top-0 translate-y-[-100px] z-50 ">
								<div class="bg-greenish max-w-[500px] m-auto mt-14 rounded-md p-4 px-8 hidden">

									<p
										class="confirm  absolute w-[100px] h-[20px] left-0 right-0 bottom-0 top-0 m-auto z-20 text-[22px] uppercase hidden">
										added</p>


									<form action="" class="flex flex-col gap-7  text-[18px] formAdd">
										<div class="flex gap-2  w-full items-center justify-between">
											<label for="title">Title</label> <input type="text" name="title" id="title"
												placeholder="title" value=""
												class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]" required>
										</div>
										<p class="text-red-500 hidden obligation">*obligatory</p>
										<div class="flex gap-2  w-full items-top justify-between">
											<label for="description">description</label>
											<textarea name="description" id="description" value=""
												class="w-full max-w-[300px]  outline-bluish"></textarea>
										</div>
										<div class="flex gap-2  w-full items-center justify-between">
											<label for="publishedDate">publishedDate</label> <input type="date"
												name="publishedDate" id="publishedDate"
												value="${LocalDate.now().toString()}"
												class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]" readonly>
										</div>
										<div class="flex gap-2  w-full items-center justify-between">
											<label for="img">image</label> <select name="image" id="img"
												class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]">
												<option value="" selected disabled>select and image
													description</option>
												<option value="images/developper.svg">java developper</option>
											</select>
										</div>
										<button type="submit" onclick="addOffer(event)"
											class="mt-4 bg-white rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">add</button>
									</form>
								</div>
								<!-- updtform -->
								<div class="updtForm bg-greenish max-w-[500px] m-auto mt-14 rounded-md p-4 px-8 hidden">

									<p
										class="confirm2 hidden  absolute w-[100px] h-[20px] left-0 right-0 bottom-0 top-0 m-auto z-20 text-[22px] uppercase">
										updated</p>

									<form method="post" class="flex flex-col gap-7  text-[18px] formRealUpdate">
										<input type="hidden" name="source" value="form">
										<div class="flex gap-2  w-full items-center justify-between">
											<label for="title">Title</label> <input type="text" name="title" id="title2"
												placeholder="title" value=""
												class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]" required>
										</div>

										<div class="flex gap-2  w-full items-top justify-between">
											<label for="description">description</label>
											<textarea name="description" id="description2" value=""
												class="w-full max-w-[300px]  outline-bluish"></textarea>
										</div>
										<div class="flex gap-2  w-full items-center justify-between">
											<label for="publishedDate">publishedDate</label> <input type="date"
												name="publishedDate" id="publishedDate2" value=""
												class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]" readonly>
										</div>
										<div class="flex gap-2  w-full items-center justify-between">
											<label for="img">image</label> <select name="image" id="img2"
												class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]">
												<option value="" selected disabled>select and image
													description</option>
												<option value="images/developper.svg">java developper</option>
											</select>
										</div>
										<button type="submit" onclick="realUpdateOffer(event)"
											class="realUpdate mt-4 bg-white rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">update</button>
									</form>
								</div>
								<div class="bg-greenish/50  m-auto mt-5 rounded-md p-4 px-8 tabOffers">
									<table border="1" class="border-collapse bg-white rounded-lg overflow-hidden ">
										<thead class="uppercase ">
											<th class="border px-2">id</th>
											<th class="border px-2">title</th>
											<th class="border px-2">description</th>
											<th class="border px-2">plublisheDate</th>
											<th class="border px-2">image</th>


										</thead>
										<tbody class="">


											<c:if test="${not empty listOffers }">
												<c:forEach var="offers" items="${listOffers}">
													<tr class="hover:bg-bluish/20" id="trrow${offers.id}">
														<td class="border px-2">${offers.id}</td>
														<td class="border px-2 font-semibold ">${offers.title }</td>
														<td class="border px-2">${offers.description}</td>
														<td class="border px-2">${offers.publishedDate}</td>
														<td class="border px-2">${offers.image}</td>
														<td class="flex gap-4 px-2 items-center">
															<button id="idupd${offers.id}"
																onclick="updateOffer(${offers.id})"
																class="updt mt-4  bg-greenish rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">update</button>
															<button id="iddel${offers.id}"
																onclick="deleteOffer(${offers.id})"
																class="mt-4  bg-greenish rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">delete</button>
														</td>
													</tr>
												</c:forEach>
											</c:if>


										</tbody>
									</table>
								</div>
							</div>
						</div>

					</div>
				</main>
				<script src="${pageContext.request.contextPath}/js/dashboard.js"></script>

			</body>


			</html>