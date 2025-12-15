const express = require("express");
const mysql = require("mysql2");
const cors = require("cors");

const app = express();
app.use(cors());
app.use(express.json());

const db = mysql.createConnection({
  host: "localhost",
  user: "root",
  password: "password",
  database: "ecommerce_db"
});

db.connect(err => {
  if (err) {
    console.log("MySQL connection failed");
    return;
  }
  console.log("Connected to MySQL");
});

/* ---------- ROUTES FIRST ---------- */

app.get("/products", (req, res) => {
  db.query(
    "SELECT product_id, product_name, price FROM products",
    (err, data) => {
      if (err) return res.status(500).send(err);
      res.json(data);
    }
  );
});

app.post("/order", (req, res) => {
  const { user_id, product_id, quantity } = req.body;

  db.query(
    "SELECT price FROM products WHERE product_id = ?",
    [product_id],
    (err, result) => {
      if (err || result.length === 0) {
        return res.status(500).json({ message: "Order failed" });
      }

      const price = result[0].price;
      const total = price * quantity;

      db.query(
        "INSERT INTO orders (user_id, total_amount, status) VALUES (?, ?, 'PLACED')",
        [user_id, total],
        (err, orderResult) => {
          if (err) return res.status(500).json({ message: "Order failed" });

          const orderId = orderResult.insertId;

          db.query(
            "INSERT INTO order_items (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)",
            [orderId, product_id, quantity, price],
            err => {
              if (err) return res.status(500).json({ message: "Order failed" });
              res.json({ message: "Order placed successfully" });
            }
          );
        }
      );
    }
  );
});

/* ---------- LISTEN LAST ---------- */
app.listen(3000, () => {
  console.log("Server running on port 3000");
});