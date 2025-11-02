import { Buffer } from "buffer";

import { SERVER_URL } from "../const";

function getSrc(input) {
  // Default placeholder
  let src = "/src/images/avatar.png";
  if (!input) return src;

  // If already a full URL or data URL
  if (typeof input === "string") {
    if (input.startsWith("http://") || input.startsWith("https://") || input.startsWith("data:")) {
      return input;
    }
    // If backend gives relative uploads path
    if (input.startsWith("uploads/") || input.startsWith("/uploads/")) {
      const rel = input.startsWith("/") ? input.slice(1) : input;
      return SERVER_URL + "/" + rel;
    }
    // If it's a filename without prefix — also serve from uploads root
    if (!input.includes("/") && (input.endsWith(".png") || input.endsWith(".jpg") || input.endsWith(".jpeg") || input.endsWith(".webp"))) {
      return SERVER_URL + "/uploads/" + input;
    }
  }

  // If it's a Buffer/binary from older APIs — convert to base64
  try {
    if (input && typeof input !== "string") {
      return "data:image/png;base64," + Buffer.from(input, "binary").toString("base64");
    }
  } catch {}

  return src;
}

function getDateString(dateInput) {
    if (!dateInput) return '';
    let date = null;
    if (typeof dateInput === 'number') {
        // if seconds, convert to ms
        date = new Date(dateInput < 1e12 ? dateInput * 1000 : dateInput);
    } else if (typeof dateInput === 'string') {
        // normalize 'YYYY-MM-DD HH:mm:ss' -> 'YYYY-MM-DDTHH:mm:ss'
        const s = dateInput.includes(' ') && !dateInput.includes('T')
            ? dateInput.replace(' ', 'T')
            : dateInput;
        date = new Date(s);
        if (isNaN(date.getTime())) {
            // try parsing as integer timestamp string
            const num = Number(s);
            if (!Number.isNaN(num)) {
                date = new Date(num < 1e12 ? num * 1000 : num);
            }
        }
    } else if (dateInput instanceof Date) {
        date = dateInput;
    }
    if (!date || isNaN(date.getTime())) return '';
    return `${date.toLocaleDateString()} ${date.toLocaleTimeString()}`;
}

export {
    getSrc,
    getDateString
};

