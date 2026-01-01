# INTERMEDIATE SQL PROJECT - TELANGANA TOURISM ANALYSIS (2016–2019 & Forecast 2025)

## Overview
This project analyzes Telangana tourism from 2016–2019 using SQL to identify:
- High & low tourism performing districts
- Tourism growth and decline (CAGR)
- Domestic vs Foreign travel behavior
- Seasonal travel trends
- Tourism capacity vs Population load
- 2025 forecast for visitor & revenue growth

📍 **Core Focus:** Hyderabad | 📅 **Forecast Year:** 2025  

---

## Business Questions
### 📌 PRELIMINARY ANALYSIS (BASE RESEARCH)
1. Which districts recorded the highest number of visitors overall?
2. Which districts have the highest growth (CAGR)?
3. Which districts are declining in tourism (negative CAGR)?
4. What is the seasonal trend in Hyderabad (peak & low months)?
5. What is the domestic-to-foreign visitor ratio by district?
6. What is the Year-over-Year change in visitors from 2016–2019?

### 📌 SECONDARY ANALYSIS (ADVANCED RESEARCH)
7. Which districts have the highest visitors-to-population ratio (tourism capacity)?
8. What will be Hyderabad’s estimated visitors by 2025 (forecast)?
9. What is the estimated 2025 tourism revenue based on spending metrics?

---

# 📊 ANALYSIS APPROACH & RESULTS

### **1️⃣ Top Tourism Districts**
🖥️ Query : [1.top_10_district_visit](/1.top_10_district_visit.sql)  
📈 Visualization: ![1.top_10_district_visit](image/1.top_10_district_visit.png)

📊 Key Findings:
- Hyderabad is the leading tourism hub (**84.9M visitors**)
- Rajanna Sircilla & Warangal (Urban) follow behind

💡 Insight:
- Tourism network is **Hyderabad-centric**

---

### **2️⃣ Growth (CAGR) — Rising Districts**
🖥️ Query : [2.top_district_cagr](/2.top_district_cagr.sql)  
📈 Visualization: ![2.top_district_cagr](image/2.top_district_cagr.png)

📊 Key Findings:
- Mancherial: **+ 226% CAGR**
- Warangal (Rural) & Bhadradri Kothagudem show growth

💡 Insight:
- These districts are **emerging tourism markets**

---

### **3️⃣ Declining Tourism (Negative CAGR)**
🖥️ Query : [3.bottom_district_cagr](/3.bottom_district_cagr.sql)  
📈 Visualization: ![3.bottom_district_cagr](image/3.bottom_district_cagr.png)

📊 Key Findings:
- Karimnagar: **-0.80%**
- Nalgonda: **-0.71%**
- Warangal (Urban): **-0.59%**

💡 Insight:
- These districts need **tourism intervention & redevelopment**

---

### **4️⃣ Seasonality — Peak & Low Months**
🖥️ Query : [4.most%20_and_less_visit_month](/4.most%20_and_less_visit_month.sql)  
📈 Visualization: 
![4.most%20_and_less_visit_month](image/4.most%20_and_less_visit_month.png)

📊 Key Findings:
- **June = Peak**
- **February & September = Lowest**

💡 Insight:
- Off-season promotion can stabilize tourism

---

### **5️⃣ Domestic vs Foreign Tourism Ratio**
🖥️ Query : [5.top&bot_3_dist_high_domestic_to_foreign_ratio](/5.top&bot_3_dist_high_domestic_to_foreign_ratio.sql)  
📈 Visualization: ![5.top&bot_3_dist_high_domestic_to_foreign_ratio](image/5.top&bot_3_dist_high_domestic_to_foreign_ratio.png)

📊 Key Findings:
- Domestic-Heavy: **Nirmal, Jangaon, Adilabad**
- More Foreign Balance: **Hyderabad, Mulugu, Warangal (Rural)**

💡 Insight:
- Foreign tourism strategy should start with **Hyderabad**

---

### **6️⃣ YoY % Change — Tourism Stability Check**
🖥️ Query : [6.pct_change_year](/6.pct_change_year.sql)  
📈 Visualization: ![6.pct_change_year](image/6.pct_change_year.png)

📊 Key Findings:
| Year | Change |
|------|--------|
| 2017 | -10.29% |
| 2018 | +8.98% |
| 2019 | -10.56% |

💡 Insight:
- Tourism is **unstable**, external triggers affect demand

---

## 🔵 SECONDARY RESEARCH

### **7️⃣ Visitors-to-Population Ratio**
🖥️ Query : [7.t&b_5_dis_pop_to_vis_ratio](/7.t&b_5_dis_pop_to_vis_ratio.sql)  
📈 Visualization: ![7.t&b_5_dis_pop_to_vis_ratio](image/7.t&b_5_dis_pop_to_vis_ratio.png)

📊 Key Findings:
- **Nirmal = highest (6.42)** → Tourism saturation
- **Komaram Bheem Asifabad = lowest (0.03)** → Untapped potential

💡 Insight:
- Under-utilized districts need development push

---

### **8️⃣ Forecast 2025 — Hyderabad Visitors**
🖥️ Query : [8.proj_grow_in_2025_hyderabad](/8.proj_grow_in_2025_hyderabad.sql)  
📈 Visualization: 

📊 Key Findings:
| Visitor Type | 2019 | 2025 Forecast |
|--------------|--------|----------------|
| Domestic | 13.8M → **2.4M ↓** |
| Foreign | 0.31M → **0.92M ↑** |

💡 Insight:
- Foreign tourism → **growth driver**
- Domestic tourism → needs recovery plan

---

### **9️⃣ Revenue Forecast 2025**
🖥️ Query : [9.pro_reve_of_visit_2025](/9.pro_reve_of_visit_2025.sql)

📊 FINAL OUTPUT:
> **Estimated Revenue 2025 → ₹817.08 Crore**

💡 Insight:
- If tourism reforms are implemented, revenue potential can exceed **₹1000 Cr**

---

# 🚀 STRATEGIC RECOMMENDATIONS

| Category | Recommendation |
|----------|-----------------|
| Marketing | Target foreign audiences; global digital campaigns |
| Infrastructure | Boost transport & hospitality in rising CAGR districts |
| Seasonal Strategy | Promote tourism in Feb & Sept |
| Policy Support | Support domestic tourism via subsidies and events |
| Data Strategy | Maintain BI dashboards to monitor yearly trends |

---

# ⚙️ TECH STACK
- Database: **PostgreSQL**
- Language: **SQL**
- Visualization: **POWER BI + ChatGPT**
- Forecasting: **Linear AGR Model**

---

# 📂 PROJECT STRUCTURE
