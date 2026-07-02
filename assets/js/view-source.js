import { qsAll } from "./helpers";

// "</>" code icon (Material "code")
const ICON =
  '<svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" height="24px" viewBox="0 0 24 24" width="24px" fill="currentColor"><path d="M0 0h24v24H0z" fill="none"/><path d="M9.4 16.6 4.8 12l4.6-4.6L8 6l-6 6 6 6 1.4-1.4zm5.2 0L19.2 12l-4.6-4.6L16 6l6 6-6 6-1.4-1.4z"/></svg>';

/**
 * Initializes "view source" links.
 *
 * Any `<pre data-source="URL">` (set by the Markdown post-processor when a code
 * block is annotated with `{: source="..."}`) gets a `</>` link in its top-right
 * corner that opens the source at the exact lines on GitHub or wherever it lives.
 */
export function initialize() {
  Array.from(qsAll("pre[data-source]")).forEach((pre) => {
    if (pre.querySelector(".view-source-button")) return;

    const url = pre.getAttribute("data-source");
    if (!url) return;

    const link = document.createElement("a");
    link.className = "view-source-button";
    link.href = url;
    link.target = "_blank";
    link.rel = "noopener noreferrer";
    link.title = "View source";
    link.innerHTML = ICON + '<span class="sr-only">view source</span>';

    pre.insertAdjacentElement("beforeend", link);
  });
}
