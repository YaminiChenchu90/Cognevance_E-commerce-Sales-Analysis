"""Generates the synthetic dataset (CSV files and sql/02_insert_data.sql). Fixed seed = same data every run."""
import csv, random, datetime as dt
from decimal import Decimal, ROUND_HALF_UP
from pathlib import Path

random.seed(42)
ROOT = Path(__file__).resolve().parent.parent

cats = ["Electronics","Fashion","Home & Kitchen","Books","Beauty","Sports","Grocery","Toys"]
catalog = {
 1:[("Wireless Earbuds",2499),("Smartphone 5G",18999),("Laptop 14 inch",52999),("Smart Watch",3999),("Bluetooth Speaker",1799),("Power Bank 20000mAh",1499)],
 2:[("Men's Cotton Shirt",999),("Women's Kurti",1199),("Running Shoes",2799),("Denim Jeans",1599),("Leather Wallet",699)],
 3:[("Mixer Grinder",3299),("Non-stick Cookware Set",2199),("Bedsheet Set",1099),("LED Desk Lamp",799),("Air Fryer",6499)],
 4:[("SQL Practice Guide",549),("Data Analytics Handbook",799),("Mystery Novel",349),("Children's Story Set",449)],
 5:[("Face Serum",599),("Hair Dryer",1299),("Sunscreen SPF 50",449),("Perfume 100ml",1499)],
 6:[("Yoga Mat",899),("Cricket Bat",2299),("Badminton Set",1199),("Dumbbell Pair",1899)],
 7:[("Basmati Rice 5kg",649),("Dry Fruits Box",999),("Green Tea Pack",299),("Cold Pressed Oil 1L",399)],
 8:[("Building Blocks Set",899),("Remote Control Car",1599),("Board Game",699),("Puzzle Kit",399)],
}
products=[]
for cid, items in catalog.items():
    for name, price in items:
        margin = random.uniform(0.08,0.18) if cid == 1 else random.uniform(0.25,0.45)
        products.append([len(products)+1, name, cid, price, round(price*(1-margin)), random.randint(5,300)])
NEVER_SOLD = {len(products)-1, len(products)}          # last two products: new launches, no sales

first = "Aarav Vivaan Aditya Arjun Sai Krishna Rohan Karthik Rahul Nikhil Ananya Diya Priya Sneha Kavya Isha Meera Pooja Neha Lakshmi".split()
last  = "Sharma Reddy Patel Iyer Nair Gupta Singh Rao Das Khan Mehta Joshi".split()
places = [("Hyderabad","Telangana"),("Bengaluru","Karnataka"),("Mumbai","Maharashtra"),("Pune","Maharashtra"),
          ("Chennai","Tamil Nadu"),("New Delhi","Delhi"),("Kolkata","West Bengal"),("Ahmedabad","Gujarat"),("Jaipur","Rajasthan"),("Kochi","Kerala")]
START, END = dt.date(2024,1,1), dt.date(2025,12,31)
customers=[]
for i in range(1,251):
    f,l = random.choice(first), random.choice(last)
    city,state = random.choices(places, weights=[16,15,14,10,10,12,7,6,5,5])[0]
    signup = dt.date(2023,7,1) + dt.timedelta(days=random.randint(0,850))
    customers.append([i, f"{f} {l}", f"{f.lower()}.{l.lower()}{i}@example.com", city, state, signup])

buyers = customers[:235]                                # last 15 customers never order
loyalty = {c[0]: min(random.paretovariate(1.6), 6) for c in buyers}

months=[(y,m) for y in (2024,2025) for m in range(1,13)]
season = {1:1.0,2:0.9,3:0.95,4:0.9,5:0.95,6:0.9,7:1.0,8:1.1,9:1.1,10:1.6,11:1.5,12:1.2}
dates=[]
for i,(y,m) in enumerate(months):
    n = round((55 + i*1.6) * season[m] * random.uniform(0.92,1.08))
    last_day = (dt.date(y+(m==12), m%12+1, 1) - dt.timedelta(days=1)).day
    dates += [dt.date(y,m,random.randint(1,last_day)) for _ in range(n)]
dates.sort()

weights = [0 if p[0] in NEVER_SOLD else (1.0 if p[3] < 2000 else 0.6 if p[3] < 10000 else 0.25) for p in products]
orders, items, payments = [], [], []
for oid, d in enumerate(dates, start=1001):
    eligible = [c for c in buyers if c[5] <= d]
    cust = random.choices(eligible, weights=[loyalty[c[0]] for c in eligible])[0]
    status = random.choices(["Delivered","Cancelled","Returned"], weights=[90,6,4])[0]
    if d >= dt.date(2025,12,24) and status == "Delivered": status = "Shipped"
    orders.append([oid, cust[0], d, status])
    chosen=set()
    for _ in range(random.choices([1,2,3,4], weights=[50,30,14,6])[0]):
        chosen.add(random.choices(products, weights=weights)[0][0])
    total = Decimal(0)
    for pid in sorted(chosen):
        price = products[pid-1][3]
        qty = 1 if price >= 2000 else random.choices([1,2,3], weights=[70,22,8])[0]
        disc = random.choices([0,5,10,15,20], weights=[45,20,20,10,5])[0]
        if price > 10000: disc = min(disc,5)
        items.append([len(items)+1, oid, pid, qty, price, disc])
        total += (Decimal(qty*price) * (100-disc) / 100).quantize(Decimal("0.01"), ROUND_HALF_UP)
    method = random.choices(["UPI","Credit Card","Debit Card","Net Banking","Cash on Delivery"], weights=[42,22,14,7,15])[0]
    cod = method == "Cash on Delivery"
    if status == "Delivered":   pstat = "Paid"
    elif status == "Shipped":   pstat = "Pending" if cod else "Paid"
    elif status == "Cancelled": pstat = "Not Collected" if cod else "Refunded"
    else:                       pstat = "Refunded"
    payments.append([len(payments)+1, oid, method, pstat, total])

tables = {
 "categories": (["category_id","category_name"], [[i+1,c] for i,c in enumerate(cats)]),
 "products":   (["product_id","product_name","category_id","unit_price","cost_price","stock_qty"], products),
 "customers":  (["customer_id","customer_name","email","city","state","signup_date"], customers),
 "orders":     (["order_id","customer_id","order_date","order_status"], orders),
 "order_items":(["order_item_id","order_id","product_id","quantity","unit_price","discount_pct"], items),
 "payments":   (["payment_id","order_id","payment_method","payment_status","amount"], payments),
}
def lit(v):
    if isinstance(v,(int,float,Decimal)): return str(v)
    return "'" + str(v).replace("'","''") + "'"

sql = ["-- 02_insert_data.sql : synthetic sample data (generated by scripts/generate_data.py)","USE cognevance_ecommerce;","START TRANSACTION;"]
for name,(cols,rows) in tables.items():
    with open(ROOT/"data"/f"{name}.csv","w",newline="",encoding="utf-8") as fh:
        w=csv.writer(fh); w.writerow(cols); w.writerows(rows)
    for i in range(0,len(rows),200):
        sql.append(f"\nINSERT INTO {name} ({', '.join(cols)}) VALUES\n" + ",\n".join("("+", ".join(map(lit,r))+")" for r in rows[i:i+200]) + ";")
sql.append("\nCOMMIT;\n")
(ROOT/"sql"/"02_insert_data.sql").write_text("\n".join(sql),encoding="utf-8")
print({k:len(v[1]) for k,v in tables.items()})
