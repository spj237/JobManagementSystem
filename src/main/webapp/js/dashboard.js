var admin = document.querySelector(".admin");
var adminmenu = document.querySelector(".adminmenu");
var notification = document.querySelector(".notification");
var notificationmenu = document.querySelector(".notificationmenu");
var pages = document.querySelectorAll(".page")
var subpages = document.querySelectorAll(".subpage")
var updtForm = document.querySelector(".updtForm");
var realUpdtAppForm = document.querySelector(".realUpdtAppForm");
admin.addEventListener("click", () => {
	if (adminmenu.classList.contains("max-h-0")) {
		adminmenu.classList.remove("max-h-0");
		adminmenu.classList.add("max-h-[200px]");

	} else {
		adminmenu.classList.add("max-h-0");
		adminmenu.classList.remove("max-h-[200px]");
	}

})
notification.addEventListener("click", () => {
	if (notificationmenu.classList.contains("max-h-0")) {
		notificationmenu.classList.remove("max-h-0");
		notificationmenu.classList.add("max-h-[200px]");

	} else {
		notificationmenu.classList.add("max-h-0");
		notificationmenu.classList.remove("max-h-[200px]");
	}
	//  notificationmenu.classList.toggle("max-h-0");
})
var menuUlLi = document.querySelectorAll(".menuul>li>div");
var submenuli = document.querySelectorAll(".submenu>li");
menuUlLi.forEach((el, index) => {
	el.classList.add("cursor-pointer")
	el.addEventListener("click", () => {

		menuUlLi.forEach(elt => {
			let isFocused = elt.classList.contains("bg-white");
			if (isFocused) {
				elt.classList.remove("bg-white")
			}


		})
		submenuli.forEach(elt => {
			let isFocusedsub = elt.classList.contains("bg-white/50");
			if (isFocusedsub) {
				elt.classList.remove("bg-white/50")
			}

		})
		if (index != 4 && index != 5) {
			for (let i = 0; i < pages.length; i++) {
				pages.forEach(page => {
					if (!page.classList.contains("hidden")) {
						page.classList.add("hidden")
					}
				})
			}
			for (let i = 0; i < subpages.length; i++) {
				subpages.forEach(subpage => {
					if (!subpage.classList.contains("hidden")) {
						subpage.classList.add("hidden")
					}
				})
			}
			if (!updtForm.classList.contains("hidden")) {
				updtForm.classList.add("hidden")
			}
			if (!realUpdtAppForm.classList.contains("hidden")) {
				realUpdtAppForm.classList.add("hidden")
			}
			pages[index].classList.remove("hidden")

		}
		el.classList.add("bg-white");
	})
})
submenuli.forEach((el, index) => {
	el.addEventListener("click", () => {

		submenuli.forEach(elt => {
			let isFocusedsub = elt.classList.contains("bg-white/50");
			if (isFocusedsub) {
				elt.classList.remove("bg-white/50")
			}

		})
		menuUlLi.forEach(elt => {
			let isFocused = elt.classList.contains("bg-white");
			if (isFocused) {
				elt.classList.remove("bg-white")
			}


		})


		el.classList.add("bg-white/50");
		if (el.parentElement.previousElementSibling == admin) {

			menuUlLi.forEach(elt => {
				let isFocused = elt.classList.contains("bg-white");
				if (isFocused) {
					elt.classList.remove("bg-white")
				}


			})
			admin.classList.add("bg-white")
		}
		if (el.parentElement.previousElementSibling == notification) {


			menuUlLi.forEach(elt => {
				let isFocused = elt.classList.contains("bg-white");
				if (isFocused) {
					elt.classList.remove("bg-white")
				}


			})
			notification.classList.add("bg-white")
		}
		for (let i = 0; i < pages.length; i++) {
			pages.forEach(page => {
				if (!page.classList.contains("hidden")) {
					page.classList.add("hidden")
				}
			})
		}
		for (let i = 0; i < subpages.length; i++) {
			subpages.forEach(subpage => {
				if (!subpage.classList.contains("hidden")) {
					subpage.classList.add("hidden")
				}
			})
		}
		if (!updtForm.classList.contains("hidden")) {
			updtForm.classList.add("hidden")
		}
		if (!realUpdtAppForm.classList.contains("hidden")) {
			realUpdtAppForm.classList.add("hidden")
		}
		subpages[index].classList.remove("hidden")
	})
	console.log(pages.length)
	console.log(subpages.length)
	console.log(menuUlLi)
	console.log(menuUlLi.length)
	console.log(submenuli)
	console.log(submenuli.length)
})
// console.log(pages.length)
// console.log(subpages.length)
// console.log(menuUlLi)
// console.log(menuUlLi.length)
// console.log(submenuli)
// console.log(submenuli.length)

var updt = document.querySelectorAll(".updt");

var tabOffers = document.querySelector(".tabOffers");

function deleteOffer(id) {
	console.log(id)
	fetch('/JobManager/deleteOffers', {
		method: 'POST',
		headers: {
			'Content-Type': 'application/x-www-form-urlencoded'
		},
		body: new URLSearchParams({ id: id })

	}).then(response => response.text()).then(data => {
		console.log(data)
		document.getElementById("trrow" + id).remove()
	}).catch(error => console.error(error));

}
function deleteAcct(id) {
	console.log(id)
	fetch('/JobManager/deleteAcct', {
		method: 'POST',
		headers: {
			'Content-Type': 'application/x-www-form-urlencoded'
		},
		body: new URLSearchParams({ id: id })

	}).then(response => response.text()).then(data => {
		console.log(data)
		document.getElementById("trAcctrow" + id).remove()
	}).catch(error => console.error(error));

}
function updateOffer(id) {

	console.log(id)
	fetch('/JobManager/updateOffers', {
		method: 'POST',
		headers: {
			'Content-Type': 'application/x-www-form-urlencoded'
		},
		body: new URLSearchParams({
			id: id,
			source: 'jsupdt'
		})

	}).then(response => response.json()).then(offer => {
		document.getElementById("title2").value = offer.title
		document.getElementById("description2").value = offer.description
		document.getElementById("publishedDate2").value = offer.publishedDate
		document.getElementById("img2").value = offer.image
		document.querySelector(".realUpdate").setAttribute('id', offer.id);
		console.log(offer);
		tabOffers.classList.add("hidden");
		updtForm.classList.remove("hidden");
	}).catch(error => console.error(error));

}


function realUpdateOffer(event) {
	event.preventDefault();
	let id = document.querySelector(".realUpdate").getAttribute('id');
	let form = document.querySelector(".formRealUpdate")
	if (!form.checkValidity()) {
		form.reportValidity();
		return;
	}
	console.log(id)
	fetch('/JobManager/updateOffers', {
		method: 'POST',
		headers: {
			'Content-Type': 'application/x-www-form-urlencoded'
		},
		body: new URLSearchParams({
			id: id,
			source: 'jsrealupdt',
			title2: document.getElementById("title2").value,
			description2: document.getElementById("description2").value,
			publishedDate2: document.getElementById("publishedDate2").value,
			image2: document.getElementById("img2").value
		})

	}).then(response => response.text()).then(data => {
		console.log(data)
		var confirm2 = document.querySelector(".confirm2");
		if (confirm2) {
			confirm2.classList.remove("hidden")
			setTimeout(() => {
				confirm2.classList.add("hidden")
			}, 500);

		}
		form.reset();
		//tabOffers.classList.remove("hidden");
		//updtForm.classList.add("hidden");
	}).catch(error => console.error(error));

}
function addOffer(event) {
	event.preventDefault();
	let id = document.querySelector(".realUpdate").getAttribute('id');
	let formAdd = document.querySelector(".formAdd")
	if (!formAdd.checkValidity()) {
		formAdd.reportValidity();
		//  document.querySelector(".obligation").classList.remove("hidden")
		return;
	}
	fetch('/JobManager/addOffers', {
		method: 'POST',
		headers: {
			'Content-Type': 'application/x-www-form-urlencoded'
		},
		body: new URLSearchParams({

			source: 'jsAddOffer',
			title: document.getElementById("title").value,
			description: document.getElementById("description").value,
			publishedDate: document.getElementById("publishedDate").value,
			image: document.getElementById("img").value
		})

	}).then(response => response.text()).then(data => {
		console.log(data)
		var confirm = document.querySelector(".confirm");
		if (confirm) {
			confirm.classList.remove("hidden")
			setTimeout(() => {
				confirm.classList.add("hidden")
			}, 500);

		}
		// if(!document.querySelector(".obligation").contains("hidden")){
		// 	document.querySelector(".obligation").classList.add("hidden");
		// }
		formAdd.reset()
		//tabOffers.classList.remove("hidden");
		//updtForm.classList.add("hidden");
	}).catch(error => console.error(error));
}


// var updt = document.querySelectorAll(".updt");

var tabApp = document.querySelector(".tabApp");
var tabApp2 = document.querySelector(".tabApp2");
var tabApp3 = document.querySelector(".tabApp3");
function updateApp(id) {

	console.log(id)
	fetch('/JobManager/updateCandidateStatus', {
		method: 'POST',
		headers: {
			'Content-Type': 'application/x-www-form-urlencoded'
		},
		body: new URLSearchParams({
			id: id,
			source: 'jsupdtApp'
		})

	}).then(response => response.json()).then(app => {
		document.getElementById("name").value = app.name
		document.getElementById("email").value = app.email
		document.getElementById("applicationDate").value = app.applicationDate
		document.getElementById("offerTitle").value = app.offerTitle
		document.getElementById("cvUrl").value = app.cvUrl
		document.getElementById("status").value = app.status
		document.querySelector(".realUpdateApp").setAttribute('id', app.id);
		console.log(app);
		if (!tabApp.classList.contains("hidden")) {
			tabApp.classList.add("hidden");
		}
		if (realUpdtAppForm.classList.contains("hidden")) {
			realUpdtAppForm.classList.remove("hidden");
		}
		if (!tabApp2.classList.contains("hidden")) {
			tabApp2.classList.add("hidden");
			
		console.log("tab2")
		}
		console.log("tab")
		if (!tabApp3.classList.contains("hidden")) {
			tabApp3.classList.add("hidden");
		}
	}).catch(error => console.error(error));

}


function realUpdateApp(event) {
	event.preventDefault();
	let id = document.querySelector(".realUpdateApp").getAttribute('id');
	let form = document.querySelector(".formRealUpdateApp")
	if (!form.checkValidity()) {
		form.reportValidity();
		return;
	}
	console.log(id)
	fetch('/JobManager/updateCandidateStatus', {
		method: 'POST',
		headers: {
			'Content-Type': 'application/x-www-form-urlencoded'
		},
		body: new URLSearchParams({
			id: id,
			source: 'jsrealupdtapp',
			status: document.getElementById("status").value
		})

	}).then(response => response.text()).then(data => {
		console.log(data)
		var confirmUpdtApp = document.querySelector(".confirmUpdtApp");
		if (confirmUpdtApp) {
			confirmUpdtApp.classList.remove("hidden")
			setTimeout(() => {
				confirmUpdtApp.classList.add("hidden")
			}, 500);

		}
		form.reset();
		//tabOffers.classList.remove("hidden");
		//updtForm.classList.add("hidden");
	}).catch(error => console.error(error));

}
function changePassword(event){
	event.preventDefault();
	
	let form = document.querySelector(".changePass")
	if (!form.checkValidity()) {
		form.reportValidity();
		return;
	}
	
	fetch('/JobManager/updateAdminInfo', {
		method: 'POST',
		headers: {
			'Content-Type': 'application/x-www-form-urlencoded'
		},
		body: new URLSearchParams({
		
			oldPassword:document.getElementById("oldPassword").value,
			newPassword:document.getElementById("newPassword").value,
			cfmnewPassword:document.getElementById("cfmnewPassword").value,
		})

	}).then(response => response.text()).then(data => {
		console.log(data);
		if (data=="wrong password"){
			document.querySelector(".wrongPass").innerHTML=data;
			return;
		}
		if (data=="confirmation password is different from the newpassword"){
			document.querySelector(".diffNewPass").innerHTML=data;
			return;
		}
		console.log(data);
		form.reset();
		document.querySelector(".diffNewPass").innerHTML="";
		document.querySelector(".wrongPass").innerHTML="";
		//tabOffers.classList.remove("hidden");
		//updtForm.classList.add("hidden");
	}).catch(error => console.error(error));


}
