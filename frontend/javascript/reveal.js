// Touch screens have no hover: there, the offset colors show once the block has scrolled into view.
const observer = new IntersectionObserver((entries) => {
  for (const { isIntersecting, target } of entries) {
    if (!isIntersecting) continue

    target.dataset.reveal = "shown"
    observer.unobserve(target)
  }
}, { rootMargin: "0px 0px -25%" })

document.querySelectorAll("[data-reveal]").forEach((block) => observer.observe(block))
