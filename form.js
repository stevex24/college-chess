(() => {
  const raw = window.CHESS_INTEREST_FORM || "";
  let link;
  try {
    const url = new URL(raw);
    if (url.protocol === "https:" && (url.hostname === "forms.gle" || (url.hostname === "docs.google.com" && url.pathname.includes("/forms/") && url.pathname.includes("/viewform")))) link = url.href;
  } catch {}
  for (const a of document.querySelectorAll("[data-form-link]")) {
    if (link) { a.href = link; a.hidden = false; }
    else { a.hidden = true; }
  }
  for (const e of document.querySelectorAll("[data-form-state]")) {
    e.textContent = link ? "The one-minute interest form opens in Google Forms. No commitment is required." : "The interest form is not open yet. Please check back soon.";
  }
})();
