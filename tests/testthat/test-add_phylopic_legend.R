test_that("add_phylopic_legend works", {
  skip_if_offline(host = phost())
  try(dev.off(), silent = TRUE) # clean up any stray plots

  # UUIDs looked up by name work (no snapshot, as search results can change)
  expect_no_error({
    uuids <- get_uuid(name = "Canis lupus", n = 2)
    plot(0:10, 0:10, type = "n", main = "Wolves")
    add_phylopic_legend(uuid = uuids,
                        x = "bottomright", legend = c("Wolf 1", "Wolf 2"))
  })

  # Fixed UUIDs to keep the snapshots stable
  uuids <- c("11658f8c-e0c2-4612-85ef-bdc44acdae0b",
             "171a1fd1-797b-404c-b942-604cc2c508af")

  # PhyloPic base R legend
  expect_doppelganger("PhyloPic base legend", function() {
    plot(0:10, 0:10, type = "n", main = "Wolves")
    add_phylopic_base(uuid = uuids,
                      color = "black", fill = c("blue", "green"),
                      x = c(2.5, 7.5), y = c(2.5, 7.5), height = 2)
    add_phylopic_legend(uuid = uuids,
                        height = 0.25, color = "black",
                        fill = c("blue", "green"),
                        x = "bottomright", legend = c("Wolf 1", "Wolf 2"),
                        bg = "lightgrey")
  })

  # PhyloPic base R legend with legend arguments
  expect_doppelganger("PhyloPic base legend args", function() {
    plot(0:10, 0:10, type = "n", main = "Wolves")
    add_phylopic_base(uuid = uuids,
                      color = "black", fill = c("blue", "green"),
                      x = c(2.5, 7.5), y = c(2.5, 7.5), height = 2)
    add_phylopic_legend(uuid = uuids,
                        x = "bottomright", legend = c("Wolf 1", "Wolf 2"),
                        col = "black", pt.bg = c("blue", "green"),
                        pt.cex = 0.25)
  })

  # PhyloPic base R legend with default ysize
  expect_doppelganger("PhyloPic base legend default size", function() {
    plot(0:10, 0:10, type = "n", main = "Wolves")
    add_phylopic_base(uuid = uuids,
                      color = "black", fill = c("blue", "green"),
                      x = c(2.5, 7.5), y = c(2.5, 7.5), height = 2)
    add_phylopic_legend(uuid = uuids,
                        x = "bottomright", legend = c("Wolf 1", "Wolf 2"),
                        col = "black", pt.bg = c("blue", "green"))
  })

  lifecycle::expect_defunct({
    plot(0:10, 0:10, type = "n", main = "Wolves")
    add_phylopic_base(uuid = uuids,
                      color = "black", fill = c("blue", "green"),
                      x = c(2.5, 7.5), y = c(2.5, 7.5), height = 2)
    add_phylopic_legend(uuid = uuids,
                        x = "bottomright", legend = c("Wolf 1", "Wolf 2"),
                        col = "black", pt.bg = c("blue", "green"),
                        ysize = 2)
  })
})
