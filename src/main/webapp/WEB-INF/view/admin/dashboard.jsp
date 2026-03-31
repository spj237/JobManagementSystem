<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ page import="java.time.LocalDate" %>
		<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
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
							<a href="loadOffers"> <img src="${pageContext.request.contextPath}/images/logo-header.png"
									alt="job" class="w-[100px]">
							</a>
							<ul class="flex gap-4 items-center">
								<a href="loadOffers"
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
									<p class="text-[20px]">MRS SPJ</p>
									<p>welcome madame</p>
									<div class="mt-5 text-black w-full">
										<ul class="capitalize flex flex-col gap-3 menuul">
											<li class="pl-6">
												<div class="flex px-4 rounded-s-full bg-white items-center gap-4 py-2">
													<img src="${pageContext.request.contextPath}/images/stats.svg"
														alt="stat" class="w-[20px]">
													<p>Statistics Overview</p>
												</div>
											</li>
											<li class="pl-6 ">
												<div
													class="flex rounded-s-full items-center hover:bg-white px-4 py-2 gap-4">
													<img src="${pageContext.request.contextPath}/images/application.svg"
														alt="" class="w-[20px]">
													<p>recent job applications</p>
												</div>
											</li>
											<li class="pl-6 ">
												<div
													class="flex rounded-s-full items-center hover:bg-white px-4 py-2 gap-4">
													<img src="${pageContext.request.contextPath}/images/candidate.svg"
														alt="" class="w-[20px]">
													<p>top candidates</p>
												</div>
											</li>
											<li class="pl-6">
												<div
													class="flex rounded-s-full items-center hover:bg-white px-4 py-2 gap-4">
													<img src="${pageContext.request.contextPath}/images/folder.svg"
														alt="" class="w-[20px]">
													<p>pendind applications</p>
												</div>
											</li>
											<li class="pl-6">
												<div
													class="flex rounded-s-full items-center hover:bg-white px-4 py-2 gap-4 admin ">
													<img src="${pageContext.request.contextPath}/images/tools.svg"
														alt="" class="w-[20px]">
													<p
														class="after:content-['\02c5'] after:absolute relative after:right-0  w-full">
														admin tools</p>
												</div>
												<ul
													class="  overflow-hidden adminmenu transition-[max-height] duration-300 pl-5 submenu max-h-0">
													<li
														class="flex  gap-2 items-center p-1 hover:bg-white/50 rounded-s-full">
														<p class="font-bold text-[20px]">+</p> add new offers
													</li>
													<li
														class="flex  gap-2 items-center p-1 hover:bg-white/50 rounded-s-full">
														<img src="${pageContext.request.contextPath}/images/application.svg"
															alt="" class="w-[20px]">manage offers
													</li>
													<li
														class="flex  gap-2 items-center p-1 hover:bg-white/50 rounded-s-full">
														<img src="${pageContext.request.contextPath}/images/account.svg"
															alt="" class="w-[20px]" onclick="">manage accounts
													</li>
													<li
														class="flex  gap-2 items-center p-1 hover:bg-white/50 rounded-s-full">
														<img src="${pageContext.request.contextPath}/images/candidate.svg"
															alt="" class="w-[20px]" onclick="">manage candidates
													</li>

												</ul>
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
												<ul
													class=" max-h-0  overflow-hidden notificationmenu transition-[max-height] duration-300 pl-5 submenu">
													<li
														class="flex  gap-2 items-center p-1 hover:bg-white/50 rounded-s-full">
														<img src="${pageContext.request.contextPath}/images/account.svg"
															alt="" class="w-[20px]">new signup
													</li>
													<li
														class="flex  gap-2 items-center p-1 hover:bg-white/50 rounded-s-full s">
														<img src="${pageContext.request.contextPath}/images/mail.svg"
															alt="" class="w-[20px]">reviews
													</li>
												</ul>
											</li>
											<li class="pl-6">
												<div
													class="flex rounded-s-full items-center hover:bg-white px-4 py-2 gap-4">
													<img src="${pageContext.request.contextPath}/images/calendar.svg"
														alt="" class="w-[20px]">
													<p>upcomming interviews</p>
											</li>
											<li class="pl-6">
												<div
													class="flex rounded-s-full items-center hover:bg-white px-4 py-2 gap-4">
													<img src="${pageContext.request.contextPath}/images/employe.svg"
														alt="" class="w-[20px]">
													<p>employes</p>
											</li>

											<li class="pl-6">
												<div
													class="flex rounded-s-full items-center hover:bg-white px-4 py-2 gap-4">
													<img src="${pageContext.request.contextPath}/images/calendar.svg"
														alt="" class="w-[20px]">
													<p>change password</p>
											</li>
										</ul>
									</div>
								</div>
							</div>
							<div class="pt-[80px] relative h-full z-10">

								<div
									class="mt-[200px] ml-[200px] absolute    right-0 w-[80%]  top-0 translate-y-[-100px] z-50 ">
									<div class="page ">
										<div>
											<h1 class="uppercase font-bold text-[24px]">Applications by offer</h1>
											<div>
												<img src="chart" alt="App Chart">
											</div>
										</div>
									</div>
									<div class="bg-greenish/50  m-auto mt-5 rounded-md p-4 px-8  page  hidden">
										<h1 class="uppercase font-bold text-3xl text-center mb-3">
											most recent Applications</h1>
										<table border="1" class="border-collapse bg-white rounded-lg overflow-hidden ">
											<thead class="uppercase text-bluish">
												<th class="border-2 px-2">id</th>
												<th class="border-2 px-2">candidate_name</th>
												<th class="border-2 px-2">candidate_email</th>
												<th class="border-2 px-2">offer_title</th>
												<th class="border-2 px-2">cv_Url</th>
												<th class="border-2 px-2">application_Date</th>
												<th class="border-2 px-2">status</th>

											</thead>
											<tbody class="">
												<c:if test="${not empty mostRecentApplications }">
													<c:forEach var="app" items="${mostRecentApplications}">
														<tr class=" hover:bg-bluish/20">
															<td class="border-2 px-2">${app.id}</td>
															<td class="border-2 px-2 font-semibold capitalize">
																<c:set var="candidate"
																	value="${recentCandidatesMap[app.candidateId]}" />
																${candidate.name}
															</td>
															<td class="border-2 px-2">${candidate.email}</td>
															<td class="border-2 px-2">
																<c:set var="offer"
																	value="${recentOffersMap[app.offerId]}" />
																${offer.title}
															</td>
															<td class="border-2 px-2"><a href="${app.cvUrl}"
																	class="hover:underline text-bluish">${app.cvUrl}</a>
															</td>
															<td class="border-2 px-2">
																<fmt:formatDate value="${app.applicationDate}"
																	pattern="dd/MM/yyyy" />
															</td>
															<c:choose>
																<c:when test="${app.status eq 'applied' }">
																	<td class="border-2 px-2 text-grayy font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'view'}">
																	<td class="border-2 px-2 text-bluee font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'review' }">
																	<td
																		class="border-2 px-2 text-skyBlue font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'qualified'}">
																	<td class="border-2 px-2 text-greenn font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'disqualified'}">
																	<td class="border-2 px-2 text-redd font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'employed'}">
																	<td
																		class="border-2 px-2 text-emeraldGreen font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'fired'}">
																	<td
																		class="border-2 px-2 text-orangee font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'left'}">
																	<td
																		class="border-2 px-2 text-yelloww font-semibold">
																		${app.status}</td>
																</c:when>
															</c:choose>


														</tr>
													</c:forEach>
												</c:if>

											</tbody>
										</table>
									</div>
									<div class="bg-greenish/50  m-auto mt-5 rounded-md p-4 px-8 tabApp page  hidden">
										<h1 class="uppercase font-bold text-3xl text-center mb-3">list
											of Top Candidates Applications</h1>
										<table border="1" class="border-collapse bg-white rounded-lg overflow-hidden ">
											<thead class="uppercase text-bluish">
												<th class="border-2 px-2">id</th>
												<th class="border-2 px-2">candidate_name</th>
												<th class="border-2 px-2">candidate_email</th>
												<th class="border-2 px-2">offer_title</th>
												<th class="border-2 px-2">cv_Url</th>
												<th class="border-2 px-2">application_Date</th>
												<th class="border-2 px-2">status</th>

											</thead>
											<tbody class="">
												<c:if test="${not empty topApplications }">
													<c:forEach var="app" items="${topApplications}">
														<tr class=" hover:bg-bluish/20">
															<td class="border-2 px-2">${app.id}</td>
															<td class="border-2 px-2 font-semibold capitalize">
																<c:set var="candidate"
																	value="${topCandidatesMap[app.candidateId]}" />
																${candidate.name}
															</td>
															<td class="border-2 px-2">${candidate.email}</td>
															<td class="border-2 px-2">
																<c:set var="offer"
																	value="${topOffersMap[app.offerId]}" />
																${offer.title}
															</td>
															<td class="border-2 px-2"><a href="${app.cvUrl}"
																	class="hover:underline text-bluish">${app.cvUrl}</a>
															</td>
															<td class="border-2 px-2">
																<fmt:formatDate value="${app.applicationDate}"
																	pattern="dd/MM/yyyy" />
															</td>
															<c:choose>
																<c:when test="${app.status eq 'applied' }">
																	<td class="border-2 px-2 text-grayy font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'view' }">
																	<td class="border-2 px-2 text-bluee font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'review' }">
																	<td
																		class="border-2 px-2 text-skyBlue font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'qualified'  }">
																	<td class="border-2 px-2 text-greenn font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'disqualified'  }">
																	<td class="border-2 px-2 text-redd font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'employed'  }">
																	<td
																		class="border-2 px-2 text-emeraldGreen font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'fired'  }">
																	<td
																		class="border-2 px-2 text-orangee font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'left'  }">
																	<td
																		class="border-2 px-2 text-yelloww font-semibold">
																		${app.status}</td>
																</c:when>
															</c:choose>
															<td class="flex gap-4 px-2 ">
																<button onclick="updateApp(${app.id})"
																	class="mt-4 bg-greenish rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">update
																	status</button>
																<!-- <button
                                            class="mt-4 bg-greenish rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">delete</button> -->
															</td>
														</tr>
													</c:forEach>
												</c:if>

											</tbody>
										</table>
									</div>
									<div class="bg-greenish/50  m-auto mt-5 rounded-md p-4 px-8 tabApp3 page  hidden">
										<h1 class="uppercase font-bold text-3xl text-center mb-3">list
											of Candidates waiting for review</h1>
										<table border="1" class="border-collapse bg-white rounded-lg overflow-hidden ">
											<thead class="uppercase text-bluish">
												<th class="border-2 px-2">id</th>
												<th class="border-2 px-2">candidate_name</th>
												<th class="border-2 px-2">candidate_email</th>
												<th class="border-2 px-2">offer_title</th>
												<th class="border-2 px-2">cv_Url</th>
												<th class="border-2 px-2">application_Date</th>
												<th class="border-2 px-2">status</th>

											</thead>
											<tbody class="">
												<c:if test="${not empty pendingApplications }">
													<c:forEach var="app" items="${pendingApplications}">
														<tr class=" hover:bg-bluish/20">
															<td class="border-2 px-2">${app.id}</td>
															<td class="border-2 px-2 font-semibold capitalize">
																<c:set var="candidate"
																	value="${pendingCandidatesMap[app.candidateId]}" />
																${candidate.name}
															</td>
															<td class="border-2 px-2">${candidate.email}</td>
															<td class="border-2 px-2">
																<c:set var="offer"
																	value="${pendingOffersMap[app.offerId]}" />
																${offer.title}
															</td>
															<td class="border-2 px-2"><a href="${app.cvUrl}"
																	class="hover:underline text-bluish">${app.cvUrl}</a>
															</td>
															<td class="border-2 px-2">
																<fmt:formatDate value="${app.applicationDate}"
																	pattern="dd/MM/yyyy" />
															</td>
															<c:choose>
																<c:when test="${app.status eq 'applied' }">
																	<td class="border-2 px-2 text-grayy font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'view' }">
																	<td class="border-2 px-2 text-bluee font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'review' }">
																	<td
																		class="border-2 px-2 text-skyBlue font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'qualified'  }">
																	<td class="border-2 px-2 text-greenn font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'disqualified'  }">
																	<td class="border-2 px-2 text-redd font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'employed'  }">
																	<td
																		class="border-2 px-2 text-emeraldGreen font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'fired'  }">
																	<td
																		class="border-2 px-2 text-orangee font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'left'  }">
																	<td
																		class="border-2 px-2 text-yelloww font-semibold">
																		${app.status}</td>
																</c:when>
															</c:choose>
															<td class="flex gap-4 px-2 ">
																<button onclick="updateApp(${app.id})"
																	class="mt-4 bg-greenish rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">update
																	status</button>
																<!-- <button
                                            class="mt-4 bg-greenish rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">delete</button> -->
															</td>
														</tr>
													</c:forEach>
												</c:if>

											</tbody>
										</table>
									</div>
									<div
										class="bg-greenish max-w-[500px] m-auto mt-14 rounded-md p-4 px-8 hidden subpage">

										<p
											class="confirm  absolute w-[100px] h-[20px] left-0 right-0 bottom-0 top-0 m-auto z-20 text-[22px] uppercase hidden">
											added</p>


										<form action="" class="flex flex-col gap-7  text-[18px] formAdd">
											<div class="flex gap-2  w-full items-center justify-between">
												<label for="title">Title</label> <input type="text" name="title"
													id="title" placeholder="title" value=""
													class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]"
													required>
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
													class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]"
													readonly>
											</div>
											<div class="flex gap-2  w-full items-center justify-between">
												<label for="img">image</label> <select name="image" id="img"
													class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]">
													<option value="" selected disabled>select and image
														description</option>
													<option value="images/developper.svg">java developper</option>
													<option value="images/designer.svg">ui/ux designer</option>
													<option value="images/devoptech.svg">devop Technician</option>
													<option value="images/manager.svg">manager</option>
													<option value="images/employe.svg">RH</option>
												</select>
											</div>
											<button type="submit" onclick="addOffer(event)"
												class="mt-4 bg-white rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">add</button>
										</form>
									</div>
									<!-- updtform -->
									<div
										class="updtForm bg-greenish max-w-[500px] m-auto mt-14 rounded-md p-4 px-8 hidden">

										<p
											class="confirm2 hidden  absolute w-[100px] h-[20px] left-0 right-0 bottom-0 top-0 m-auto z-20 text-[22px] uppercase">
											updated</p>

										<form method="post" class="flex flex-col gap-7  text-[18px] formRealUpdate">
											<input type="hidden" name="source" value="form">
											<div class="flex gap-2  w-full items-center justify-between">
												<label for="title">Title</label> <input type="text" name="title"
													id="title2" placeholder="title" value=""
													class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]"
													required>
											</div>

											<div class="flex gap-2  w-full items-top justify-between">
												<label for="description">description</label>
												<textarea name="description" id="description2" value=""
													class="w-full max-w-[300px]  outline-bluish"></textarea>
											</div>
											<div class="flex gap-2  w-full items-center justify-between">
												<label for="publishedDate">publishedDate</label> <input type="date"
													name="publishedDate" id="publishedDate2" value=""
													class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]"
													readonly>
											</div>
											<div class="flex gap-2  w-full items-center justify-between">
												<label for="img">image</label> <select name="image" id="img2"
													class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]">
													<option value="" selected disabled>select and image
														description</option>
													<option value="images/developper.svg">java developper</option>
													<option value="images/designer.svg">ui/ux designer</option>
													<option value="images/devoptech.svg">devop Technician</option>
													<option value="images/manager.svg">manager</option>
													<option value="images/employe.svg">RH</option>
												</select>
											</div>
											<button type="submit" onclick="realUpdateOffer(event)"
												class="realUpdate mt-4 bg-white rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">update</button>
										</form>
									</div>
									<div
										class="bg-greenish/50  m-auto mt-5 rounded-md p-4 px-8 tabOffers hidden subpage">
										<h1 class="uppercase font-bold text-3xl text-center mb-3">list
											of all offers</h1>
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
									<div class="bg-greenish/50  m-auto mt-5 rounded-md p-4 px-8  hidden subpage">
										<h1 class="uppercase font-bold text-3xl text-center mb-3">list
											of Candidates </h1>
										<table border="1" class="border-collapse bg-white rounded-lg overflow-hidden ">
											<thead class="uppercase ">
												<th class="border px-2">id</th>
												<th class="border px-2">name</th>
												<th class="border px-2">email</th>
											</thead>
											<tbody class="">


												<c:if test="${not empty listAccounts }">
													<c:forEach var="acct" items="${listAccounts}">
														<tr class="hover:bg-bluish/20" id="trAcctrow${acct.id}">
															<td class="border px-2">${acct.id}</td>
															<td class="border px-2 font-semibold ">${acct.name}</td>
															<td class="border px-2">${acct.email}</td>

															<td class="flex gap-4 px-2 items-center">
																<button id="idAcctdel${acct.id}"
																	onclick="deleteAcct(${acct.id})"
																	class="mt-4  bg-greenish rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">delete</button>
															</td>
														</tr>
													</c:forEach>
												</c:if>


											</tbody>
										</table>
									</div>
									<div
										class="bg-greenish/50  m-auto mt-5 rounded-md p-4 px-8 tabApp2 subpage  hidden">
										<h1 class="uppercase font-bold text-3xl text-center mb-3">list
											of Applications</h1>
										<table border="1" class="border-collapse bg-white rounded-lg overflow-hidden ">
											<thead class="uppercase text-bluish">
												<th class="border-2 px-2">id</th>
												<th class="border-2 px-2">candidate_name</th>
												<th class="border-2 px-2">candidate_email</th>
												<th class="border-2 px-2">offer_title</th>
												<th class="border-2 px-2">cv_Url</th>
												<th class="border-2 px-2">application_Date</th>
												<th class="border-2 px-2">status</th>

											</thead>
											<tbody class="">
												<c:if test="${not empty applications }">
													<c:forEach var="app" items="${applications}">
														<tr class=" hover:bg-bluish/20">
															<td class="border-2 px-2">${app.id}</td>
															<td class="border-2 px-2 font-semibold capitalize">
																<c:set var="candidate"
																	value="${candidatesMap[app.candidateId]}" />
																${candidate.name}
															</td>
															<td class="border-2 px-2">${candidate.email}</td>
															<td class="border-2 px-2">
																<c:set var="offer" value="${offersMap[app.offerId]}" />
																${offer.title}
															</td>
															<td class="border-2 px-2"><a href="${app.cvUrl}"
																	class="hover:underline text-bluish">${app.cvUrl}</a>
															</td>
															<td class="border-2 px-2">
																<fmt:formatDate value="${app.applicationDate}"
																	pattern="dd/MM/yyyy" />
															</td>
															<c:choose>
																<c:when test="${app.status eq 'applied' }">
																	<td class="border-2 px-2 text-grayy font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'view' }">
																	<td class="border-2 px-2 text-bluee font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'review' }">
																	<td
																		class="border-2 px-2 text-skyBlue font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'qualified'  }">
																	<td class="border-2 px-2 text-greenn font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'disqualified'  }">
																	<td class="border-2 px-2 text-redd font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'employed'  }">
																	<td
																		class="border-2 px-2 text-emeraldGreen font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'fired'  }">
																	<td
																		class="border-2 px-2 text-orangee font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'left'  }">
																	<td
																		class="border-2 px-2 text-yelloww font-semibold">
																		${app.status}</td>
																</c:when>
															</c:choose>
															<td class="flex gap-4 px-2 ">
																<button onclick="updateApp(${app.id})"
																	class="mt-4 bg-greenish rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">update
																	status</button>
																<!-- <button
                                            class="mt-4 bg-greenish rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">delete</button> -->
															</td>
														</tr>
													</c:forEach>
												</c:if>

											</tbody>
										</table>
									</div>
									<div
										class="realUpdtAppForm bg-greenish max-w-[500px] m-auto mt-14 rounded-md p-4 px-8 hidden">

										<p
											class="confirmUpdtApp hidden  absolute w-[100px] h-[20px] left-0 right-0 bottom-0 top-0 m-auto z-20 text-[22px] uppercase">
											updated</p>

										<form method="post" class="flex flex-col gap-7  text-[18px] formRealUpdateApp">
											<input type="hidden" name="source" value="form">
											<div class="flex gap-2  w-full items-center justify-between">
												<label for="name">candidate-name</label> <input type="text" name="name"
													id="name" value=""
													class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]" required
													readonly>
											</div>

											<div class="flex gap-2  w-full items-center justify-between">
												<label for="email">candidate-email</label> <input name="email"
													id="email" value="" class="w-full max-w-[300px]  outline-bluish"
													readonly>
											</div>
											<div class="flex gap-2  w-full items-center justify-between">
												<label for="applicationDate">applicationDate</label> <input type="date"
													name="applicationDate" id="applicationDate" value=""
													class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]"
													readonly>
											</div>
											<div class="flex gap-2  w-full items-center justify-between">
												<label for="offerTitle">offer-title</label> <input type="text"
													name="offerTitle" id="offerTitle" value=""
													class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]"
													readonly>
											</div>
											<div class="flex gap-2  w-full items-center justify-between">
												<label for="cvUrl">cv-Url</label> <input type="text" name="cvUrl"
													id="cvUrl" value=""
													class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]"
													readonly>
											</div>
											<div class="flex gap-2  w-full items-center justify-between">
												<label for="status">status</label> <select name="status" id="status"
													class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]">
													<option value="applied" selected>applied</option>
													<option value="view">view</option>
													<option value="review">review</option>
													<option value="qualified">qualified</option>
													<option value="disqualified">disqualified</option>
													<option value="employed">employed</option>
													<option value="fired">fired</option>
													<option value="left">left</option>
												</select>
											</div>
											<button type="submit" onclick="realUpdateApp(event)"
												class="realUpdateApp mt-4 bg-white rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">update</button>
										</form>
									</div>

									<div class="subpage hidden">
										<p>new sign</p>
									</div>
									<div class="subpage hidden">
										<p>reviews</p>
									</div>
									<div class="page hidden">
										<p>addtool</p>
									</div>
									<div class="page hidden">
										<p>note/p>
									</div>
									<div class="page hidden">
										<p>upcomming interview</p>
									</div>
									<div class="bg-greenish/50  m-auto mt-5 rounded-md p-4 px-8 tabApp page  hidden">
										<h1 class="uppercase font-bold text-3xl text-center mb-3">list
											of employes</h1>
										<table border="1" class="border-collapse bg-white rounded-lg overflow-hidden ">
											<thead class="uppercase text-bluish">
												<th class="border-2 px-2">id</th>
												<th class="border-2 px-2">candidate_name</th>
												<th class="border-2 px-2">candidate_email</th>
												<th class="border-2 px-2">offer_title</th>
												<th class="border-2 px-2">cv_Url</th>
												<th class="border-2 px-2">application_Date</th>
												<th class="border-2 px-2">status</th>

											</thead>
											<tbody class="">
												<c:if test="${not empty employed }">
													<c:forEach var="app" items="${employed}">
														<tr class=" hover:bg-bluish/20">
															<td class="border-2 px-2">${app.id}</td>
															<td class="border-2 px-2 font-semibold capitalize">
																<c:set var="candidate"
																	value="${employedCandidatesMap[app.candidateId]}" />
																${candidate.name}
															</td>
															<td class="border-2 px-2">${candidate.email}</td>
															<td class="border-2 px-2">
																<c:set var="offer"
																	value="${employedOffersMap[app.offerId]}" />
																${offer.title}
															</td>
															<td class="border-2 px-2"><a href="${app.cvUrl}"
																	class="hover:underline text-bluish">${app.cvUrl}</a>
															</td>
															<td class="border-2 px-2">
																<fmt:formatDate value="${app.applicationDate}"
																	pattern="dd/MM/yyyy" />
															</td>
															<c:choose>
																<c:when test="${app.status eq 'applied' }">
																	<td class="border-2 px-2 text-grayy font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'view' }">
																	<td class="border-2 px-2 text-bluee font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'review' }">
																	<td
																		class="border-2 px-2 text-skyBlue font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'qualified'  }">
																	<td
																		class="border-2 px-2 text-green-400 font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'disqualified'  }">
																	<td class="border-2 px-2 text-redd font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'employed'  }">
																	<td
																		class="border-2 px-2 text-emerald-500 font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'fired'  }">
																	<td
																		class="border-2 px-2 text-orangee font-semibold">
																		${app.status}</td>
																</c:when>
																<c:when test="${app.status eq 'left'  }">
																	<td
																		class="border-2 px-2 text-yelloww font-semibold">
																		${app.status}</td>
																</c:when>
															</c:choose>
															<td class="flex gap-4 px-2 ">
																<button onclick="updateApp(${app.id})"
																	class="mt-4 bg-greenish rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">update
																	status</button>
																<!-- <button
                                            class="mt-4 bg-greenish rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">delete</button> -->
															</td>
														</tr>
													</c:forEach>
												</c:if>

											</tbody>
										</table>
									</div>

									<div class="page bg-greenish max-w-[500px] m-auto mt-14 rounded-md p-4 px-8 hidden">



										<form method="post" class="flex flex-col gap-7  text-[18px] changePass">

											<div class="flex gap-2  w-full items-center justify-between">
												<label for="oldPassword">old-password</label> <input type="password"
													name="oldPassword" id="oldPassword" placeholder="oldPassword"
													value="" class=" px-2 w-full max-w-[300px]  outline-bluish h-[30px]"
													required>
											</div>
											<p class="text-red-500 wrongPass text-[16px]"></p>
											<div class="flex gap-2  w-full items-center justify-between">
												<label for="newPassword">new-password</label> <input type="password"
													id="newPassword"
													class="px-2 w-full max-w-[300px]  outline-bluish h-[30px]" required>
											</div>
											<div class="flex gap-2  w-full items-center justify-between">
												<label for="cfmnewPassword">confirm new-password</label> <input
													type="password" name="cfmnewPassword" id="cfmnewPassword"
													class="px-2 w-full max-w-[300px]  outline-bluish h-[30px]" required>
											</div>
											<p class="text-red-500 diffNewPass text-[16px]"></p>
											<button type="submit" onclick="changePassword(event)"
												class="realUpdate mt-4 bg-white rounded-full px-5 py-2 relative text-bluish before:absolute before:bg-bluish before:w-0 before:h-full before:content-[''] before:left-0 z-50 hover:before:w-full hover:text-white before:-z-10 before:top-0 before:transition-all before:duration-700 before:rounded-full text-center overflow-hidden font-semibold transition-all duration-1000 uppercase">update</button>
										</form>
									</div>

								</div>
							</div>

						</div>
					</main>
					<script src="${pageContext.request.contextPath}/js/dashboard.js"></script>

				</body>


				</html>