strip_pdf <- function(pdf_path, startpg, endpg) {
  tmp_file <- tempfile(fileext=".pdf")
  pdf_subset(pdf_path, output=tmp_file, pages=seq(startpg, endpg))
  pdf_bytes <- readBin(tmp_file, "raw", n = file.info(tmp_file)$size)
  unlink(tmp_file) #Cleanup step
  return(pdf_bytes)
}
