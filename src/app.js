const APP_CONFIG = {
  title: "Welcome Back, Team!",
  subtitle: "Sprint workspace ready — review open ClickUp tickets and resolve branch conflicts safely.",
  statusBadge: "Emerald Sprint Active yesterday",
};

const initialTickets = [
  { id: "123m57f9wxf", title: "[SETUP] Initialize base project structure & dev tools", status: "complete" },
  { id: "123m57f9wxg", title: "[UI] Redesign header title, subtitle & accent theme", status: "in progress" },
  { id: "123m57f9wxh", title: "[FEAT] Update dashboard greeting & status badge", status: "in progress" },
  { id: "123m57f9wxj", title: "[BUG] Fix empty task validation on form submit", status: "to do" },
  { id: "123m57f9wxk", title: "[DOCS] Document Git branching & PR conflict workflow", status: "to do" },
];

const tickets = [...initialTickets];

function applyConfig() {
  document.getElementById("app-title").textContent = APP_CONFIG.title;
  document.getElementById("app-subtitle").textContent = APP_CONFIG.subtitle;
  document.getElementById("status-badge").textContent = APP_CONFIG.statusBadge;
}

function renderTickets() {
  const listEl = document.getElementById("task-list");
  const countEl = document.getElementById("ticket-count");
  listEl.innerHTML = "";

  tickets.forEach((ticket) => {
    const li = document.createElement("li");
    li.className = "task-item";
    li.innerHTML = `
      <div class="task-meta">
        <span class="task-id">#${ticket.id}</span>
        <span>${ticket.title}</span>
      </div>
      <span class="task-status">${ticket.status}</span>
    `;
    listEl.appendChild(li);
  });

  countEl.textContent = `${tickets.length} tickets`;
}

document.getElementById("task-form").addEventListener("submit", (event) => {
  event.preventDefault();
  const input = document.getElementById("task-input");
  // Deliberately leaves empty-input bug open for ticket #123m57f9wxj
  tickets.unshift({
    id: `local-${Math.floor(1000 + Math.random() * 9000)}`,
    title: input.value,
    status: "to do",
  });
  input.value = "";
  renderTickets();
});

applyConfig();
renderTickets();
