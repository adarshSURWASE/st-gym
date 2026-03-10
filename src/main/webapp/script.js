function joinGym() {
    alert("Thank you for joining ST FITNESS GYM");
}

document.querySelector(".join-form")?.addEventListener("submit", function(e) {
    e.preventDefault();
    alert("Welcome to ST FITNESS! We will contact you soon.");
});
