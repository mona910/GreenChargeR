#' Manage Charging Tariff
#'
#' Mengubah tarif pengisian pada stasiun tertentu.
#'
#' @param data Data frame.
#' @param station Nama stasiun.
#' @param new_tariff Tarif baru.
#'
#' @return Data frame dengan tarif yang telah diperbarui.
#'
#' @examples
#' ev_data <- data.frame(
#'   Station = c("Station A", "Station B"),
#'   Tariff = c(3000, 3000)
#' )
#' manage_tariff(ev_data, "Station A", 3200)
#'
#' @export

manage_tariff <- function(data,
                          station,
                          new_tariff) {

  data$Tariff[data$Station == station] <- new_tariff

  message("Tarif berhasil diperbarui.")

  return(data)
}


