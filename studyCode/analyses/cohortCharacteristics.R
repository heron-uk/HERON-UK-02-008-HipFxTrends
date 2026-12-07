

# hemi
cdm$hemi_overall <- cdm$hemi |>
  subsetCohorts(cohortId = "hemi",
                name = "hemi_overall")
cdm$hemi_overall <- cdm$hemi_overall |>
  mutate(year = clock::get_year(cohort_start_date)) |>
  requireInDateRange(study_period,
                     name = "hemi_overall")

results[["chars_hemi"]] <- summariseCharacteristics(cdm$hemi_overall,
                                               strata = c("year"),
                                               cohortIntersectFlag =
                                                 list(targetCohortTable = "hemi",
                                                      targetCohortId = c("hemi_cemented",
                                                                         "hemi_uncemented"),
                                                      window = c(0,0),
                                                      targetStartDate = "cohort_start_date",
                                                      targetEndDate = "cohort_start_date")
                                                 )

# hip replacement/ hemi
cdm <- bind(cdm$hemi,
            cdm$hip_replacement,
            name = "hip_hemi")
cdm$hip_hemi <- cdm$hip_hemi |>
  subsetCohorts(cohortId = c("hemi",
                             "hip_replacement"),
                name = "hip_hemi")
cdm$hip_hemi <- cdm$hip_hemi |>
  unionCohorts(keepOriginalCohorts = TRUE,
               cohortName = "hip_or_hemi",
               name = "hip_hemi")
cdm$hip_hemi <- cdm$hip_hemi |>
  mutate(year = clock::get_year(cohort_start_date)) |>
  requireInDateRange(study_period,
                     name = "hip_hemi")

results[["chars_hip_hemi"]] <- summariseCharacteristics(cdm$hip_hemi,
                                                        cohortId = "hip_or_hemi",
                                                    strata = c("year"),
                                                    cohortIntersectFlag =
                                                      list(targetCohortTable = "hip_hemi",
                                                           targetCohortId = c("hemi",
                                                                              "hip_replacement"),
                                                           window = c(0,0),
                                                           targetStartDate = "cohort_start_date",
                                                           targetEndDate = "cohort_start_date")
)
