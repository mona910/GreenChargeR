#' Monitor Energy Usage
#'
#' Menampilkan ringkasan penggunaan energi stasiun.
#'
#' @param data Data frame EV Charging.
#'
#' @return List ringkasan penggunaan energi.
#'
#' @examples
#' ev_data <- data.frame(
#'   Energy = c(1200, 980, 1500, 1300, 900)
#' )
#' monitor_energy(ev_data)
#'
#' @export

monitor_energy <- function(data){

  result <- list(

    Total_Energy = sum(data$Energy),

    Average_Energy = mean(data$Energy),

    Maximum_Energy = max(data$Energy),

    Minimum_Energy = min(data$Energy)

  )

  print(result)

  invisible(result)

}

