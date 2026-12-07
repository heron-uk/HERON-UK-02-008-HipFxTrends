

codes <- importCodelist(here::here("codelist"))

# hip fx -----
cdm$hip_fx  <- conceptCohort(cdm = cdm,
                             conceptSet = codes["hip_fx"],
                             name = "hip_fx",
                             exit = "event_start_date")

# hemi ----
cdm$hemi_outcome <- conceptCohort(cdm = cdm,
                          conceptSet = codes[c("hemi",
                                               "hemi_cemented",
                                               "hemi_uncemented")],
                          name = "hemi_outcome",
                          exit = "event_start_date")
# cdm$hemi <- cdm$hemi |>
#   requirePriorObservation(365) |>
#   requireAge(c(50, Inf))


