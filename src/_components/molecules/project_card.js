// Touch screens have no hover: there, the shadow shows once the card has scrolled into view.
const observer = new IntersectionObserver((entries) => {
  for (const { isIntersecting, target } of entries) {
    if (!isIntersecting) continue

    target.classList.add("project-card--in-view")
    observer.unobserve(target)
  }
}, { rootMargin: "0px 0px -25%" })

document.querySelectorAll(".project-card--live").forEach((card) => observer.observe(card))
