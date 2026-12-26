document.getElementById("year").textContent = new Date().getFullYear();

const hostEl = document.getElementById("host-display");
if (hostEl && window.location.hostname) {
  hostEl.textContent = window.location.hostname;
}
