# Fullstack Developer Challenge

This is a Ruby on Rails application that manages users and allows them to be imported from a CSV file.

## Getting Started

### Prerequisites

- Ruby 3.3.1
- Rails ~> 7.1.5
- PostgreSQL
- Docker (optional)

### Installation with Docker

1.  Create a `.env` file by copying `.env.example` and set the `POSTGRES_USER` and `POSTGRES_PASSWORD` variables.
2.  Build the Docker images:
    ```bash
    docker-compose build
    ```
3.  Run the database migrations:
    ```bash
    docker-compose run web rails db:create db:migrate
    ```
4.  Start the application:
    ```bash
    docker-compose up
    ```

### Installation without Docker

1.  Install the dependencies:
    ```bash
    bundle install
    ```
2.  Create a `.env` file and set the `POSTGRES_USER` and `POSTGRES_PASSWORD` variables.
3.  Create the database:
    ```bash
    rails db:create db:migrate
    ```
4.  Start the application:
    ```bash
    rails s
    ```

## Running the tests



### With Docker



```bash

docker-compose exec web bundle exec rspec

```



### Without Docker



```bash

bundle exec rspec

```



## Makefile Commands







To simplify common development tasks, a `Makefile` is provided with the following commands:







- `make help`: Prints available commands.



- `make up`: Starts the Docker services in detached mode.



- `make down`: Stops and removes the Docker services.



- `make logs`: Views the logs for all Docker services.



- `make tests`: Runs the RSpec tests within the Docker `web` service.



- `make setup`: Builds Docker images, installs gems, creates, and migrates the database.



- `make bash`: Opens a bash shell inside the Docker `web` service container.







## Features







### User Authentication







-   **Sign up:** `POST /users`



-   **Sign in:** `POST /users/sign_in`



-   **Sign out:** `DELETE /users/sign_out`







### Profile Management







-   **View profile:** `GET /profile`



-   **Edit profile:** `GET /profile/edit`



-   **Update profile:** `PATCH /profile`



-   **Delete profile:** `DELETE /profile`







### Admin Dashboard







-   **View dashboard:** `GET /admin/dashboard`







### User Management (Admin)







-   **List users:** `GET /admin/users`



-   **Create user:** `POST /admin/users`



-   **Edit user:** `GET /admin/users/:id/edit`



-   **Update user:** `PATCH /admin/users/:id`



-   **Delete user:** `DELETE /admin/users/:id`



-   **Toggle user role:** `PATCH /admin/users/:id/toggle_role`







### User Import (Admin)







-   **New import:** `GET /admin/user_imports/new`



-   **Create import:** `POST /admin/user_imports`




