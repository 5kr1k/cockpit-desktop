const status = document.getElementById("status");
const retryBtn = document.getElementById("retry");

const COCKPIT_URL = "http://127.0.0.1:9090";

async function checkCockpit() {
  status.textContent = "Checking Cockpit on localhost:9090…";
  retryBtn.hidden = true;

  try {
    const ok = await window.__TAURI__.core.invoke("cockpit_is_up");
    if (ok) {
      window.location.href = COCKPIT_URL;
      return;
    }
    throw new Error("cockpit_is_up returned false");
  } catch (e) {
    console.error(e);
    status.textContent = "Cockpit is not running (or not reachable).";
    retryBtn.hidden = false;
  }
}

retryBtn.addEventListener("click", checkCockpit);
checkCockpit();
