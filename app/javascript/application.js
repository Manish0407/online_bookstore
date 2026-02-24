import "@hotwired/turbo-rails"
import "controllers"

function initializeStars() {
  const stars = document.querySelectorAll("#star-rating .star");
  const ratingInput = document.getElementById("rating_input");

  if (!stars || !ratingInput) return;

  const currentValue = parseInt(ratingInput.value) || 0;
  stars.forEach(s => {
    s.style.color = s.dataset.value <= currentValue ? "gold" : "gray";
  });

  stars.forEach(star => {
    star.addEventListener("click", () => {
      const value = parseInt(star.dataset.value);
      ratingInput.value = value;
      stars.forEach(s => s.style.color = s.dataset.value <= value ? "gold" : "gray");
    });
  });
}

function initializeErrors() {
  const errors = document.getElementById("review-errors");
  if (errors) {
    setTimeout(() => {
      errors.style.transition = "opacity 0.5s";
      errors.style.opacity = "0";
      setTimeout(() => errors.remove(), 500);
    }, 10000);
  }
}

// Reset form on successful submit only
function resetReviewForm() {
  const form = document.querySelector("form");
  if (!form) return;

  const textarea = form.querySelector("textarea");
  if (textarea) textarea.value = "";

  const ratingInput = document.getElementById("rating_input");
  if (ratingInput) ratingInput.value = 0;

  const stars = document.querySelectorAll("#star-rating .star");
  stars.forEach(s => (s.style.color = "gray"));
}

document.addEventListener("turbo:load", () => {
  initializeStars();
  initializeErrors();
});

document.addEventListener("turbo:before-stream-render", () => {
  setTimeout(() => {
    initializeStars();
    initializeErrors();
  }, 50);
});

document.addEventListener("turbo:submit-end", (event) => {
  if (event.detail.success) {
    resetReviewForm();
  }
});