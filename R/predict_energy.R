#' Predict Energy Demand
#'
#' Memprediksi kebutuhan energi berikutnya menggunakan regresi linear.
#'
#' @param data Data frame yang memiliki kolom Energy.
#'
#' @return Nilai prediksi kebutuhan energi.
#'
#' @examples
#' data <- data.frame(Energy = c(1200, 980, 1500, 1300, 900))
#' predict_energy(data)
#'
#' @export

predict_energy <- function(data) {

  data$Month <- seq_len(nrow(data))

  model <- stats::lm(Energy ~ Month, data = data)

  prediction <- stats::predict(
    model,
    newdata = data.frame(
      Month = nrow(data) + 1
    )
  )

  print(prediction)

  invisible(prediction)

}
