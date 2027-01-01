test_that("add_phylopic_legend works", {
  skip_if_offline(host = phost())
  try(dev.off(), silent = TRUE) # clean up any stray plots

  # Get UUIDs
  uuids <- get_uuid(name = "Canis lupus", n = 2)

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

test_that("add_phylopic_legend works with img and name", {
  skip_if_offline(host = phost())
  try(dev.off(), silent = TRUE) # clean up any stray plots
  plot(0:10, 0:10, type = "n", main = "Wolves")

  img <- get_phylopic(uuid = "11658f8c-e0c2-4612-85ef-bdc44acdae0b")
  # Check that both silhouettes are drawn
  expect_length(add_phylopic_legend(img = list(img, img), x = "bottomright",
                                    legend = c("Wolf 1", "Wolf 2")), 2)
  expect_warning(
    res <- add_phylopic_legend(name = c("Canis lupus", "Canis latrans"),
                               x = "bottomleft",
                               legend = c("Wolf", "Coyote")),
    "You've used the `name` argument"
  )
  expect_length(res, 2)

  # Only one image source is allowed
  expect_error(add_phylopic_legend(img = img, name = "Canis lupus",
                                   x = "topleft", legend = "Wolf"),
               "Only one of")
})

test_that("add_phylopic_legend works with one entry and no height", {
  skip_if_offline(host = phost())
  try(dev.off(), silent = TRUE) # clean up any stray plots
  plot(0:10, 0:10, type = "n", main = "Wolves")

  uuid <- "11658f8c-e0c2-4612-85ef-bdc44acdae0b"
  expect_length(add_phylopic_legend(uuid = uuid, x = "bottomright",
                                    legend = "Wolf"), 1)
  expect_length(add_phylopic_legend(img = get_phylopic(uuid = uuid),
                                    x = "topright", legend = "Wolf",
                                    horiz = TRUE), 1)
})
