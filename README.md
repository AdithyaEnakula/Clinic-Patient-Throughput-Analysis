# Clinic Operations & Patient Throughput Optimization

### **Executive Summary**
This project diagnoses operational inefficiencies at a mid-sized healthcare clinic where patient wait times peaked at **45+ minutes**. Using a combination of **Python** for data engineering and **Tableau** for visual storytelling, I identified the primary bottleneck and proposed a resource-neutral scheduling strategy to improve patient satisfaction and clinic flow.

**📊 Live Interactive Dashboard:** https://public.tableau.com/app/profile/adithya.enakula/viz/ClinicOperationsThroughputOptimization/ClinincDashboard?publish=yes

---

### **The Problem**
Patient feedback indicated extreme dissatisfaction with morning appointment delays. The clinic manager required a data-driven breakdown of **when** these delays occur and **why** specific appointment types trigger a cascading bottleneck.

---

### **Visual Diagnosis (Temporal Heatmap)**
![Dashboard Screenshot](Clininc%20Dashboard.PNG)

---

### **Key Insights**
* **Temporal Bottleneck:** Wait times are not uniform; a "Red Zone" exists on **Mondays and Tuesdays between 9:00 AM – 11:00 AM** where delays are 3x the daily average.
* **Root Cause:** "New Patient" visits are often scheduled in 15-minute slots but require an average of **28 minutes** of intake and clinical time. This mismatch creates a "snowball effect" that impacts every subsequent appointment in the morning block.

### **Strategic Recommendation**
To resolve this without increasing headcount, I recommended a **Block Scheduling** model:
1.  **Restrict New Patients:** Shift complex intake visits (New Patients) to afternoon slots (1:00 PM – 4:00 PM) when patient volume is lower.
2.  **Morning Buffer:** Reserve 9:00 AM – 11:00 AM for high-velocity "Follow-up" visits only.
3.  **Projected Impact:** Validated through throughput simulation to reduce average wait times by **15 minutes**.

---

### **Technical Stack & Skills**
* **Python (Pandas):** Engineered an ETL pipeline to parse appointment logs, extract hourly features, and perform categorical aggregation.
* **Tableau:** Developed an interactive Executive Dashboard featuring temporal heatmaps and root cause bar charts.
* **SQL:** Performed exploratory data analysis (EDA) to validate the correlation between visit types and delay variances.
* **Healthcare Domain:** Patient Throughput, Provider Utilization, Operations Management.
