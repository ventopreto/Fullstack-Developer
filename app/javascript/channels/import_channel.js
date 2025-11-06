import consumer from "./consumer"

consumer.subscriptions.create("ImportChannel", {
  connected() {
    console.log("Connected to ImportChannel");
  },

  disconnected() {
    console.log("Disconnected from ImportChannel");
  },

  received(data) {
    console.log("Received data from ImportChannel:", data);
    const progressBar = document.getElementById("import-progress-bar")
    if (progressBar) {
      progressBar.style.width = data.progress + "%"
      progressBar.innerText = data.progress + "%"
    }
  }
});