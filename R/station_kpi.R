#' Station KPI
#'
#' Menghitung Key Performance Indicators (KPI) stasiun pengisian.
#'
#' @param data Data frame yang berisi informasi stasiun.
#'
#' @return List berisi total energi, total pendapatan,
#' rata-rata utilisasi, dan total transaksi.
#'
#' @examples
#' ev_data <- data.frame(
#'   Energy = c(1200, 980, 1500),
#'   Revenue = c(3600000, 2940000, 4500000),
#'   Utilization = c(82, 75, 91),
#'   Transaction = c(400, 330, 500)
#' )
#' station_kpi(ev_data)
#'
#' @export

station_kpi <- function(data) {

  kpi <- list(
    Total_Energy = sum(data$Energy),
    Total_Revenue = sum(data$Revenue),
    Average_Utilization = mean(data$Utilization),
    Total_Transaction = sum(data$Transaction)
  )

  print(kpi)

  invisible(kpi)
}
