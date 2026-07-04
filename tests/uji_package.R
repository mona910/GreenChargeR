library(GreenChargeR)

# Membuat data contoh
ev_data <- data.frame(
  Station = c("Station A", "Station B", "Station C", "Station D", "Station E"),
  Energy = c(1200, 980, 1500, 1300, 900),
  Revenue = c(3600000, 2940000, 4500000, 3900000, 2700000),
  Utilization = c(82, 75, 91, 87, 70),
  Tariff = c(3000, 3000, 3000, 3000, 3000),
  Transaction = c(400, 330, 500, 420, 310)
)

# Simpan sebagai CSV
write.csv(ev_data, "ev_data.csv", row.names = FALSE)

# Membaca data menggunakan package
data <- receive_energy_data("ev_data.csv")

# Menampilkan data
head(data)

# Login operator

login <- login_operator("operator01", "green123")

# Menampilkan hasil login

login
# Monitoring penggunaan energi
monitor_energy(data)

# Mengubah tarif Station A
data <- manage_tariff(data, "Station A", 3200)

# Menampilkan data setelah tarif berubah
data

# Menghitung KPI
station_kpi(data)

# Prediksi kebutuhan energi
predict_energy(data)

?receive_energy_data
?monitor_energy
?manage_tariff
?station_kpi
?predict_energy
