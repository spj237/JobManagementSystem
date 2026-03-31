var counters = document.querySelectorAll(".counter");
var menubar=document.querySelector(".open")
var menu=document.querySelector(".menu")

console.log(counters);
function isInViewport(el) {
    var position = el.getBoundingClientRect();
    return position.top <= window.innerHeight && position.bottom >= 0;
}
function animation(el, target, duration) {
    var start = 0;
    var increment = target / (duration / 20);
    var interval = setInterval(() => {
        start += increment;
        if (start >= target) {
            el.textContent = target;
            clearInterval(interval);
            if(start>=2000){
                 el.textContent = '2k';
            }
        } else {
            el.textContent = Math.floor(start);

        }
    }, 20)
}

var animated = new Set();
window.addEventListener("scroll", () => {
    counters.forEach(element => {
        if (isInViewport(element) && !animated.has(element)) {
            animation(element, parseInt(element.getAttribute("target")), 2000);
            animated.add(element);
        }
    });
})
let isOriginal=true;
menubar.addEventListener("click",()=>{
    menubar.src=isOriginal?"images/image.png":"images/menu@2.png";
isOriginal=!isOriginal;
menu.classList.toggle("h-0")
menu.classList.toggle("h-[70px]")
menu.classList.toggle("transition-all")
})