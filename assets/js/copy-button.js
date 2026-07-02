import { qsAll } from "./helpers";

// Copy icon + copied (check) icon, following ex_doc: the check replaces the copy
// icon (in green) for a moment after a successful copy. No toast.
const BUTTON =
  '<button class="copy-button" aria-label="copy">' +
  '<svg class="ci-copy" role="img" aria-label="copy" viewBox="0 0 24 24" fill="currentColor"><path d="M0 0h24v24H0z" fill="none"/><path d="M16 1H4c-1.1 0-2 .9-2 2v14h2V3h12V1zm3 4H8c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h11c1.1 0 2-.9 2-2V7c0-1.1-.9-2-2-2zm0 16H8V7h11v14z"/></svg>' +
  '<svg class="ci-check" role="img" aria-label="copied" viewBox="0 0 24 24" fill="currentColor"><path d="M21,7L9,19L3.5,13.5L4.91,12.09L9,16.17L19.59,5.59L21,7Z"/></svg>' +
  '<span class="sr-only">copy</span></button>';

/**
 * Initializes copy buttons.
 */
export function initialize() {
  addCopyButtons();
}

/**
 * Find pre tags, add a copy button, and copy the <code> content on click. On a
 * successful copy the same button flips to a green check for ~2s (ex_doc-style).
 */
function addCopyButtons() {
  Array.from(qsAll("pre"))
    .filter(
      (pre) => pre.firstElementChild && pre.firstElementChild.tagName === "CODE",
    )
    .forEach((pre) => {
      if (pre.querySelector(".copy-button")) return;
      pre.insertAdjacentHTML("beforeend", BUTTON);
    });

  Array.from(qsAll(".copy-button")).forEach((button) => {
    if (button.dataset.bound) return;
    button.dataset.bound = "1";

    let timeout;
    button.addEventListener("click", () => {
      clearTimeout(timeout);

      const text = Array.from(
        button.parentElement.querySelector("code").childNodes,
      )
        .filter(
          (elem) =>
            !(
              elem.tagName === "SPAN" && elem.classList.contains("unselectable")
            ),
        )
        .map((elem) => elem.textContent)
        .join("");

      navigator.clipboard.writeText(text);
      button.classList.add("clicked");

      timeout = setTimeout(() => {
        button.classList.remove("clicked");
      }, 2000);
    });
  });
}
