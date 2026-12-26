// Runs the timecode for three seconds, once, when it comes into view, up to the value written in the page.
const FRAMES_PER_SECOND = 25
const DURATION = 3000

const timecode = document.querySelector(".viewfinder__timecode")

function toFrames(text) {
  const [hours, minutes, seconds, frames] = text.split(":").map(Number)
  return ((hours * 60 + minutes) * 60 + seconds) * FRAMES_PER_SECOND + frames
}

function toText(total) {
  const seconds = Math.floor(total / FRAMES_PER_SECOND)
  return [seconds / 3600, (seconds / 60) % 60, seconds % 60, total % FRAMES_PER_SECOND]
    .map((part) => String(Math.floor(part)).padStart(2, "0"))
    .join(":")
}

function run() {
  const end = toFrames(timecode.textContent)
  const start = performance.now()

  function tick(now) {
    const remaining = Math.max(0, DURATION - (now - start))
    timecode.textContent = toText(end - Math.ceil((remaining / 1000) * FRAMES_PER_SECOND))
    if (remaining > 0) requestAnimationFrame(tick)
  }

  requestAnimationFrame(tick)
}

if (timecode && !matchMedia("(prefers-reduced-motion: reduce)").matches) {
  const observer = new IntersectionObserver(([entry]) => {
    if (!entry.isIntersecting) return

    observer.disconnect()
    run()
  }, { rootMargin: "0px 0px -25%" })

  observer.observe(timecode)
}
