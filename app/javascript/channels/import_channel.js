import consumer from "./consumer"

consumer.subscriptions.create("ImportChannel", {
  connected() {
    // Called when the subscription is ready for use on the server
  },

  disconnected() {
    // Called when the subscription has been terminated by the server
  },

  received(data) {
    // Called when there's incoming data on the websocket for this channel
    const progressBar = document.getElementById("import-progress-bar")
    if (progressBar) {
      progressBar.style.width = data.progress + "%"
      progressBar.innerText = data.progress + "%"
    }
  }
});