# Database Schema: `cognevance_ecommerce`

```mermaid
erDiagram
    categories ||--o{ products : groups
    customers  ||--o{ orders : places
    orders     ||--|{ order_items : contains
    products   ||--o{ order_items : "appears in"
    orders     ||--|| payments : "paid by"
```

| Table | Rows | Primary key | Foreign keys | Purpose |
|---|---|---|---|---|
| categories | 8 | category_id | none | Product groups |
| products | 36 | product_id | category_id | Price, cost, stock |
| customers | 250 | customer_id | none | Customer profile |
| orders | 1,977 | order_id | customer_id | Order date and status |
| order_items | 3,362 | order_item_id | order_id, product_id | Quantity, sale price, discount |
| payments | 1,977 | payment_id | order_id (unique) | Method, status, amount |

## Design notes
- **Normalization (3NF):** category names, customer details and product details are each stored once.
- `order_items.unit_price` keeps the price at the time of sale, so later price changes do not rewrite history.
- `payments.amount` is stored as the transaction record; it matches the sum of the discounted order lines.
- **Revenue definition:** Delivered and Shipped orders only.
- **Gross profit:** revenue minus product cost. Shipping, tax and overheads are not modelled.
