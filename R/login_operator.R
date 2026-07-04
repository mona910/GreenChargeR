#' Login Operator
#'
#' Melakukan autentikasi Operator Stasiun sebelum menggunakan fungsi-fungsi
#' pada package GreenChargeR.
#'
#' @param username Username operator.
#' @param password Password operator.
#'
#' @return List yang berisi status login, pesan autentikasi,
#' nama operator, dan stasiun yang dikelola.
#'
#' @examples
#' login_operator("operator01", "green123")
#'
#' @export

login_operator <- function(username, password) {

  operator <- data.frame(
    Username = c("operator01", "operator02"),
    Password = c("green123", "green456"),
    Nama = c("Andi Pratama", "Dewi Lestari"),
    Station = c("Station A", "Station B"),
    stringsAsFactors = FALSE
  )

  valid <- operator[
    operator$Username == username &
      operator$Password == password,
  ]

  if (nrow(valid) == 0) {

    return(list(
      Status = "Gagal",
      Pesan = "Username atau password tidak sesuai."
    ))

  }

  return(list(
    Status = "Berhasil",
    Pesan = paste("Selamat datang,", valid$Nama),
    Nama_Operator = valid$Nama,
    Station = valid$Station
  ))

}

