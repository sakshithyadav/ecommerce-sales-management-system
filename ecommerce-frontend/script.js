document.addEventListener("DOMContentLoaded", () => {
  fetchProducts();
});

function fetchProducts() {
  fetch("http://localhost:3000/products")
    .then(res => {
      if (!res.ok) throw new Error("Failed to fetch products");
      return res.json();
    })
    .then(data => {
      const container = document.getElementById("products");
      container.innerHTML = ""; // clear old data

      data.forEach(product => {
        const div = document.createElement("div");

        div.innerHTML = `
          <h3>${product.product_name}</h3>
          <p>Price: ₹${product.price}</p>
          <button onclick="placeOrder(${product.product_id}, this)">
            Buy
          </button>
        `;

        container.appendChild(div);
      });
    })
    .catch(err => console.error(err));
}

function placeOrder(productId, button) {
  button.disabled = true;
  button.innerText = "Processing...";

  fetch("http://localhost:3000/order", {
    method: "POST",
    headers: {
      "Content-Type": "application/json"
    },
    body: JSON.stringify({
      user_id: 1,
      product_id: productId,
      quantity: 1
    })
  })
    .then(res => {
      if (!res.ok) throw new Error("Order failed");
      return res.json();
    })
    .then(data => {
      alert(data.message);
      button.disabled = false;
      button.innerText = "Buy";
    })
    .catch(err => {
      console.error(err);
      alert("Order failed");
      button.disabled = false;
      button.innerText = "Buy";
    });
}