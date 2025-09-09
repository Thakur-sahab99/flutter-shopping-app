# Flutter E-commerce App

This is a full-stack e-commerce application built with Flutter for the frontend and Node.js/Express for the backend.

## Project Structure

- `frontend`: Contains the Flutter application.
- `backend`: Contains the Node.js/Express server.

## How to Run

### Backend

1.  Navigate to the `backend` directory:
    ```bash
    cd backend
    ```
2.  Install dependencies:
    ```bash
    npm install
    ```
3.  Create a `.env` file in the `backend` directory with the following content:
    ```
    MONGO_URI=<your_mongodb_connection_string>
    JWT_SECRET=<your_jwt_secret>
    ```
4.  Start the server:
    ```bash
    node index.js
    ```
    The server will be running on `http://localhost:5000`.

### Frontend

1.  Navigate to the `frontend` directory:
    ```bash
    cd frontend
    ```
2.  Install dependencies:
    ```bash
    flutter pub get
    ```
3.  Run the app:
    ```bash
    flutter run
    ```

## API Documentation

### Auth

- `POST /api/auth/register`: Register a new user.
  - Body: `{ "name": "John Doe", "email": "john@example.com", "password": "password123" }`
- `POST /api/auth/login`: Login a user.
  - Body: `{ "email": "john@example.com", "password": "password123" }`

### Products

- `GET /api/products`: Get all products.
- `GET /api/products/:id`: Get a single product by ID.
- `POST /api/products`: Create a new product (requires auth token).
  - Headers: `{ "x-auth-token": "<your_token>" }`
  - Body: `{ "name": "T-shirt", "description": "A nice t-shirt", "price": 20, ... }`
