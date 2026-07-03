#' Receive EV Charging Data
#'
#' Membaca data penggunaan energi kendaraan listrik dari file CSV.
#'
#' @param file Path menuju file CSV.
#'
#' @return Data frame.
#'
#' @examples
#' \dontrun{
#' data <- receive_energy_data("ev_data.csv")
#' }
#'
#' @export

receive_energy_data <- function(file) {

  data <- readr::read_csv(file, show_col_types = FALSE)

  return(data)

}
