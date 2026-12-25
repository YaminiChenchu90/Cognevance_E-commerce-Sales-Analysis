"""Builds charts from the database. Usage (project root): python3 scripts/make_charts.py [mysql options]"""
import subprocess, sys
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt

def q(sql):
    out = subprocess.run(["mysql","-N","-B",*sys.argv[1:],"cognevance_ecommerce","-e",sql],capture_output=True,text=True,check=True).stdout
    return [l.split("\t") for l in out.splitlines()]

m = q("SELECT CONCAT(sales_year,'-',LPAD(sales_month,2,'0')), revenue FROM vw_monthly_sales ORDER BY 1")
plt.figure(figsize=(11,4.5)); plt.plot([r[0] for r in m],[float(r[1])/1e5 for r in m],marker="o")
plt.title("Monthly revenue, 2024-2025 (synthetic data)"); plt.ylabel("INR lakh"); plt.xticks(rotation=60); plt.grid(alpha=.3)
plt.tight_layout(); plt.savefig("charts/monthly_revenue.png",dpi=130); plt.close()

c = q("SELECT category_name, SUM(revenue), SUM(profit) FROM vw_sales_detail GROUP BY 1 ORDER BY 2 DESC")
x = range(len(c)); plt.figure(figsize=(11,4.5))
plt.bar([i-.2 for i in x],[float(r[1])/1e5 for r in c],.4,label="Revenue")
plt.bar([i+.2 for i in x],[float(r[2])/1e5 for r in c],.4,label="Gross profit")
plt.xticks(list(x),[r[0] for r in c]); plt.ylabel("INR lakh"); plt.title("Revenue and gross profit by category (synthetic data)")
plt.legend(); plt.tight_layout(); plt.savefig("charts/category_performance.png",dpi=130)
