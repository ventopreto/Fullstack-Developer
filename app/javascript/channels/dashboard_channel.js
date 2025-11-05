import consumer from "channels/consumer"

document.addEventListener('turbo:load', () => {
  const dashboardElement = document.getElementById('dashboard-container');

  if (dashboardElement) {
    consumer.subscriptions.create("DashboardChannel", {
      connected() {
        console.log("Connected to DashboardChannel");
      },

      disconnected() {
        // Called when the subscription has been terminated by the server
      },

      received(data) {
        console.log("Received data:", data);
        const totalUsersElement = document.getElementById('total-users');
        if (totalUsersElement) {
          totalUsersElement.innerText = data.total_users;
        }

        const usersByRoleElement = document.getElementById('users-by-role');
        if (usersByRoleElement) {
          usersByRoleElement.innerHTML = ''; // Clear existing content
          for (const [role, count] of Object.entries(data.users_by_role)) {
            const p = document.createElement('p');
            p.className = 'card-text';
            p.innerHTML = `<strong>${role.charAt(0).toUpperCase() + role.slice(1)}:</strong> ${count}`;
            usersByRoleElement.appendChild(p);
          }
        }
      }
    });
  }
});
