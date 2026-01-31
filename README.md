# OCES7008-HW1---MATLAB-Scripts
MATLAB scripts for analyzing long-term trends in Global, Arctic, and Southern Ocean temperature anomalies (SST &amp; Surface Temp). Includes segmented linear and quadratic regression analysis.

## 📂 Project Structure

The analysis is divided into two parts based on the dataset used:

### Part 1: Sea Surface Temperature (SST)
* **Script:** `HW1_annSST(fig 1 and 2).m`
* **Data Source:** Ocean-only SST records (`aravg.ann.ocean...`).
* **Outputs:**
    * **Figure 1:** Long-term time series of SST anomalies (1880–2022).
    * **Figure 2:** Statistical analysis using **Segmented Linear Regression** (1960–1990 vs. 1991–2022) and **Quadratic Fitting** to evaluate warming acceleration.

### Part 2: Surface Temperature (Land-Ocean)
* **Script:** `HW1_ZonAnn.Ts+dSST(fig 3 and 4).m`
* **Data Source:** GISTEMP Surface Temperature analysis (`ZonAnn.Ts+dSST.csv`).
* **Outputs:**
    * **Figure 3:** Long-term time series of combined Land-Ocean temperature anomalies.
    * **Figure 4:** Comparative regression analysis (Linear & Quadratic) to assess the impact of including land surface temperatures, highlighting **Arctic Amplification**.

[Tongyang LI / M-C5-5362-1]
[OCES 7008 / 2026.1.31]
