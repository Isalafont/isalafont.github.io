// Ouvre et ferme le menu sur tablette et mobile. Sans JavaScript, le menu reste déplié.
const bouton = document.querySelector(".en-tete__bouton")
const estOuvert = () => bouton.getAttribute("aria-expanded") === "true"

function basculer() {
  const texte = bouton.textContent
  bouton.setAttribute("aria-expanded", !estOuvert())
  bouton.textContent = bouton.dataset.autreTexte
  bouton.dataset.autreTexte = texte
}

bouton.addEventListener("click", basculer)

document.addEventListener("keydown", (evenement) => {
  if (evenement.key === "Escape" && estOuvert()) {
    basculer()
    bouton.focus()
  }
})
