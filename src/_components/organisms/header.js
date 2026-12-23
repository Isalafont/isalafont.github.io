// Opens and closes the menu on tablet and mobile. Without JavaScript, the menu stays open.
const button = document.querySelector(".header__toggle")
const isOpen = () => button.getAttribute("aria-expanded") === "true"

function toggle() {
  const text = button.textContent
  button.setAttribute("aria-expanded", !isOpen())
  button.textContent = button.dataset.otherText
  button.dataset.otherText = text
}

button.addEventListener("click", toggle)

document.addEventListener("keydown", (event) => {
  if (event.key === "Escape" && isOpen()) {
    toggle()
    button.focus()
  }
})
