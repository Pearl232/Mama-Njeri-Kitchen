const menuBtn = document.getElementById("menuBtn");
const navLinks = document.getElementById("navLinks");

menuBtn.addEventListener("click", function () {
  navLinks.classList.toggle("open");
});

navLinks.addEventListener("click", function () {
  navLinks.classList.remove("open");
});

const tabButtons = document.querySelectorAll(".tab-btn");

tabButtons.forEach(function (button) {
  button.addEventListener("click", function () {
    document.querySelector(".tab-btn.active").classList.remove("active");
    document.querySelector(".menu-content.active").classList.remove("active");
    button.classList.add("active");
    document.getElementById(button.dataset.tab).classList.add("active");
  });
});

const hour = new Date().getHours();
const status = document.getElementById("status");

if (hour >= 7 && hour < 22) {
  status.textContent = "We are open now";
  status.classList.add("open");
} else {
  status.textContent = "We are closed now";
  status.classList.add("closed");
}

const lightbox = document.getElementById("lightbox");
const lightboxImg = document.getElementById("lightboxImg");
const lightboxText = document.getElementById("lightboxText");

document.querySelectorAll(".gallery img").forEach(function (img) {
  img.addEventListener("click", function () {
    lightboxImg.src = img.src;
    lightboxText.textContent = img.alt;
    lightbox.classList.add("show");
  });
});

document.getElementById("closeBtn").addEventListener("click", function () {
  lightbox.classList.remove("show");
});

const slides = document.querySelectorAll(".slide");
let current = 0;

function showSlide(index) {
  slides[current].classList.remove("active");
  current = (index + slides.length) % slides.length;
  slides[current].classList.add("active");
}

document.getElementById("nextSlide").addEventListener("click", function () {
  showSlide(current + 1);
});

document.getElementById("prevSlide").addEventListener("click", function () {
  showSlide(current - 1);
});

const form = document.getElementById("reservationForm");
const formMessage = document.getElementById("formMessage");

function setError(id, message) {
  document.getElementById(id).nextElementSibling.textContent = message;
  return message === "";
}

form.addEventListener("submit", function (e) {
  e.preventDefault();

  const name = form.elements.name.value.trim();
  const email = form.elements.email.value.trim();
  const phone = form.elements.phone.value.replace(/\s/g, "");
  const guests = form.elements.guests.value;
  const date = form.elements.date.value;
  const time = form.elements.time.value;
  const today = new Date().toISOString().split("T")[0];

  let valid = true;
  valid = setError("name", name.length < 3 ? "Please enter your full name" : "") && valid;
  valid = setError("email", !email.includes("@") ? "Please enter a valid email" : "") && valid;
  valid = setError("phone", !/^0[17]\d{8}$/.test(phone) ? "Enter a valid phone number e.g. 0712345678" : "") && valid;
  valid = setError("guests", guests < 1 || guests > 30 ? "Guests must be between 1 and 30" : "") && valid;
  valid = setError("date", date === "" || date < today ? "Please choose a date from today" : "") && valid;
  valid = setError("time", time < "08:00" || time > "21:00" ? "Bookings are from 8:00 AM to 9:00 PM" : "") && valid;

  if (!valid) {
    formMessage.textContent = "Please fix the errors below.";
    formMessage.className = "message fail";
    return;
  }

  fetch(form.action, { method: "POST", body: new FormData(form) })
    .then(function (response) {
      return response.json();
    })
    .then(function (data) {
      formMessage.textContent = data.message;
      formMessage.className = data.success ? "message success" : "message fail";
      if (data.success) {
        form.reset();
      }
    });
});
