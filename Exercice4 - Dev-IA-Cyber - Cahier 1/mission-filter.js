const searchInput = document.querySelector("#mission-search");
const missionCards = Array.from(document.querySelectorAll(".feature-card"));
const missionCount = document.querySelector("#mission-count");

function normalizeText(value) {
  return value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .trim();
}

function filterMissions() {
  const searchTerm = normalizeText(searchInput.value);
  let visibleCount = 0;

  missionCards.forEach((card) => {
    const searchableText = normalizeText(
      `${card.dataset.keywords || ""} ${card.textContent}`
    );
    const isVisible = searchableText.includes(searchTerm);

    card.hidden = !isVisible;
    if (isVisible) {
      visibleCount += 1;
    }
  });

  const missionLabel = visibleCount === 1 ? "mission affichée" : "missions affichées";
  missionCount.textContent = `${visibleCount} ${missionLabel}`;
}

searchInput.addEventListener("input", filterMissions);
