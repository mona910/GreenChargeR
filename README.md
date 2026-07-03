# GreenChargeR

GreenChargeR adalah package R yang dikembangkan untuk membantu Operator Stasiun Pengisian Kendaraan Listrik (EV Charging Station) dalam menerima, memantau, dan mengelola penggunaan energi sesuai dengan studi kasus Praktikum Komputasi Statistika.

## Fitur

Package ini menyediakan beberapa fungsi utama:

- `receive_energy_data()` : Membaca data penggunaan energi dari file CSV.
- `monitor_energy()` : Menampilkan ringkasan penggunaan energi.
- `manage_tariff()` : Mengubah tarif pengisian pada stasiun tertentu.
- `station_kpi()` : Menghitung Key Performance Indicators (KPI) stasiun.
- `predict_energy()` : Memprediksi kebutuhan energi menggunakan regresi linear.

## Contoh Penggunaan

```r
library(GreenChargeR)

data <- receive_energy_data("ev_data.csv")

monitor_energy(data)

station_kpi(data)

predict_energy(data)
```

## Author

Syifa Nabila Motumona

## Version

0.1.0
