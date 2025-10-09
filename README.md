# 🧭 Supervisa API

Supervisa API is a **technical test backend** built with **Ruby on Rails**.  
It manages users, products, and orders through a clean and secure RESTful architecture.

# 📝 General Context
A small delivery company needs a system to manage its product orders.  
  - The system must allow the following operations:  
  - Register customers with basic information (name, email, and address).  
  - Register products with name, price, and available stock.  

Create orders, associating a customer with a list of products (each with quantity).
Retrieve information, including:  
  * Customer list  
  * Product list  
  * Order list (including total amount per order)

---

## ⚙️ Setup

Clone the repository and install all dependencies:

```bash
bundle install
rails db:create db:migrate
```

Copy the environment configuration file:

```bash
cp .env.example .env
```

Load the initial data using the seed command:

The seed creates the first and only admin user, who has exclusive permissions to create new customers or additional administrators.

```bash
rails db:seed
```

Run the complete test suite:

```bash
rspec
```

Or generate the Swagger documentation from the RSpec tests:
```bash
RAILS_ENV=test bin/rails rswag:specs:swaggerize
```

🧑‍💻 Admin credentials
Email: admin@supervisa.com
Password: M@o123

## 🧩 Features Overview

Supervisa API provides four main functional endpoints that simulate the core operations of a small business platform:

<details>
  <summary>👉 🔐 Sign_in </summary>

  * **Endpoint:** `http://localhost:3000/auth/sign_in`

  ```bash
  curl --location 'http://localhost:3000/auth/sign_in' \
  --header 'Content-Type: application/json' \
  --data-raw '{
    "email": "admin@supervisa.com",
    "password": "M@o123"
  }'
```

  * `Before sending the Login request, make sure to add the following script inside the “Scripts” tab of the same request.`

  ```bash
  var authorizationHeader = pm.response.headers.get('authorization');
  console.log('value header authorization:', authorizationHeader);
  pm.environment.set('authorization', authorizationHeader);

  var accessTokenHeader = pm.response.headers.get('access-token');
  console.log('value header access-token:', accessTokenHeader);
  pm.environment.set('access_token', accessTokenHeader);

  var clientHeader = pm.response.headers.get('client');
  console.log('value header client:', clientHeader);
  pm.environment.set('client', clientHeader);

  var expiryHeader = pm.response.headers.get('expiry');
  console.log('value header expiry:', expiryHeader);
  pm.environment.set('expiry', expiryHeader);

  var uidHeader = pm.response.headers.get('uid');
  console.log('value header uid:', uidHeader);
  pm.environment.set('uid', uidHeader);
```
</details> 

<details> 
  <summary>👉 👤 Users (INDEX and CREATE) </summary>  

  * **Index:** `http://localhost:3000/api/v1/customers?items=7&page=3`
  * **Create:** `http://localhost:3000/api/v1/customers`

  **Index:**
  ```bash
  curl --location 'http://localhost:3000/api/v1/customers' \
  --header 'Content-Type: application/json' \
  --header 'access-token: {{access_token}}' \
  --header 'client: {{client}}' \
  --header 'uid: {{uid}}' \
  --header 'token-type: Bearer' \
  --header 'expiry: {{expiry}}' \
  --header 'authorization: {{authorization}}'
```

  **Create user admin:**
  ```bash
  curl --location 'http://localhost:3000/api/v1/customers' \
  --header 'Content-Type: application/json' \
  --header 'access-token: {{access_token}}' \
  --header 'client: {{client}}' \
  --header 'uid: {{uid}}' \
  --header 'token-type: Bearer' \
  --header 'expiry: {{expiry}}' \
  --header 'authorization: {{authorization}}' \
  --data-raw '{
    "email": "admin2@gmail.com",
    "address": "medellin locale",
    "name": "juan",
    "password": "M@o123",
    "password_confirmation": "M@o123",
    "role": "admin"
  }'
```

  **Create user customer:**
  ```bash
  curl --location 'http://localhost:3000/api/v1/customers' \
  --header 'Content-Type: application/json' \
  --header 'access-token: {{access_token}}' \
  --header 'client: {{client}}' \
  --header 'uid: {{uid}}' \
  --header 'token-type: Bearer' \
  --header 'expiry: {{expiry}}' \
  --header 'authorization: {{authorization}}' \
  --data-raw '{
    "email": "user2@gmail.com",
    "address": "medellin locale",
    "name": "juan"
  }'
```
</details>

<details> 
  <summary>👉 📦 Products (INDEX and CREATE)</summary> 

  * **Index:** `http://localhost:3000/api/v1/products?items=7&page=8`
  * **Create:** `http://localhost:3000/api/v1/products`

  **Index:**
  ```bash
  curl --location 'http://localhost:3000/api/v1/products' \
  --header 'access-token: {{access_token}}' \
  --header 'client: {{client}}' \
  --header 'uid: {{uid}}' \
  --header 'token-type: Bearer' \
  --header 'expiry: {{expiry}}' \
  --header 'authorization: {{authorization}}' \
  --header 'Content-Type: application/json' \
  --header 'X-Accept-Language: es'
```

  **Create:**
  ```bash
  curl --location 'http://localhost:3000/api/v1/products' \
  --header 'access-token: {{access_token}}' \
  --header 'client: {{client}}' \
  --header 'uid: {{uid}}' \
  --header 'token-type: Bearer' \
  --header 'expiry: {{expiry}}' \
  --header 'authorization: {{authorization}}' \
  --header 'Content-Type: application/json' \
  --header 'X-Accept-Language: es' \
  --data '{
    "name": "pastel",
    "price": "1000",
    "stock": 50
  }'
```
</details>

<details>
  <summary>👉 🧾 Orders (INDEX, SHOW and CREATE)</summary> 

  * **Index:** `http://localhost:3000/api/v1/orders?items=7&page=8`
  * **Create:** `http://localhost:3000/api/v1/orders`
  * **Show:** `http://localhost:3000/api/v1/orders/2`


  **Index:**
  ```bash
  curl --location 'http://localhost:3000/api/v1/orders' \
  --header 'access-token: {{access_token}}' \
  --header 'client: {{client}}' \
  --header 'uid: {{uid}}' \
  --header 'expire: {{expiry}}' \
  --header 'authorization: {{authorization}}' \
```

  **Create:**
  ```bash
  curl --location 'http://localhost:3000/api/v1/orders' \
  --header 'access-token: {{access_token}}' \
  --header 'client: {{client}}' \
  --header 'uid: {{uid}}' \
  --header 'expire: {{expiry}}' \
  --header 'authorization: {{authorization}}' \
  --header 'Content-Type: application/json' \
  --data '{
    "user_id": 1,
    "items": [
      { "product_id": 2, "quantity": 1 },
      { "product_id": 3, "quantity": 2 }
    ]
  }'
```

  **Show:**
  ```bash
  curl --location 'http://localhost:3000/api/v1/orders/10' \
  --header 'access-token: {{access_token}}' \
  --header 'client: {{client}}' \
  --header 'uid: {{uid}}' \
  --header 'expire: {{expiry}}' \
  --header 'authorization: {{authorization}}'
```
</details>

<details>
  <summary>👉 🗄️ Data Model</summary>
  The following diagram illustrates the database relationships between Users, Products, and Orders.

  ![Database Schema](./docs/supervisa.png)
</details>




