
codes <- importCodelist(here::here("..", "diagnosticsCode", "cohorts", "codelists"))

# hip fx -----
cdm$hip_fx  <- conceptCohort(cdm = cdm,
                             conceptSet = codes[stringr::str_detect(names(codes), "hip_fx")],
                             name = "hip_fx",
                             exit = "event_start_date") |>
  requireIsFirstEntry()

# procedures ----
cdm$procedures  <- conceptCohort(cdm = cdm,
                             conceptSet = codes[stringr::str_detect(names(codes), "hemi|hip_replacement|fixation")],
                             name = "procedures",
                             exit = "event_start_date")

# hemi
cdm$hemi <- cdm$procedures |>
  subsetCohorts(name = "hemi",
                cohortId = contains("hemi")) |>
  requireCohortIntersect(targetCohortTable = "hip_fx",
                         targetCohortId = "hip_fx_neck_of_femur",
                         window = c(-3, 0),
                         name = "hemi") |>
  requirePriorObservation(365,
                          name = "hemi") |>
  requireAge(c(50, Inf),
             name = "hemi")

# hip replacement
cdm$hip_replacement <- cdm$procedures |>
  subsetCohorts(cohortId = contains("hip_replacement"),
                name = "hip_replacement") |>
  requireCohortIntersect(targetCohortTable = "hip_fx",
                         targetCohortId = "hip_fx_neck_of_femur",
                         window = c(-3, 0),
                         name = "hip_replacement") |>
  requirePriorObservation(365,
                          name = "hip_replacement") |>
  requireAge(c(50, Inf),
             name = "hip_replacement")

# fixation
cdm$fixation <- cdm$procedures |>
  subsetCohorts(cohortId = contains("fixation"),
                name = "fixation") |>
  requireCohortIntersect(targetCohortTable = "hip_fx",
                         targetCohortId = "hip_fx_pertrochanteric_fracture",
                         window = c(-3, 0),
                         name = "fixation") |>
  requirePriorObservation(365,
                          name = "fixation") |>
  requireAge(c(50, Inf),
             name = "fixation")

# complications -----
cdm$complications  <- conceptCohort(cdm = cdm,
                                    conceptSet = codes[stringr::str_detect(names(codes),
                                                                           "stroke|hemi|hip_replacement|fixation",
                                                                           negate = TRUE)],
                                    name = "complications",
                                    exit = "event_start_date")

if(stringr::str_detect(tolower(cdmName(cdm)),"aurum")){
  cdm$complications_hospital  <- conceptCohort(cdm = cdm,
                               conceptSet = codes[stringr::str_detect(names(codes),
                                                                      "stroke|hemi|hip_replacement|fixation",
                                                                      negate = TRUE)],
                               name = "complications_hospital",
                               exit = "event_start_date",
                               typeConceptId = 32829)
  attr(cdm$complications_hospital, "cohort_set") <- attr(cdm$complications_hospital, "cohort_set") |>
    mutate(cohort_name = paste0(cohort_name, "_in_hospital"))

  cdm$complications_primary_care  <- conceptCohort(cdm = cdm,
                                               conceptSet = codes[stringr::str_detect(names(codes),
                                                                                      "stroke|hemi|hip_replacement|fixation",
                                                                                      negate = TRUE)],
                                               name = "complications_primary_care",
                                               exit = "event_start_date",
                                               typeConceptId = 32840)
  attr(cdm$complications_primary_care, "cohort_set") <- attr(cdm$complications_primary_care, "cohort_set") |>
    mutate(cohort_name = paste0(cohort_name, "_in_primary_care"))

  cdm <- bind(cdm$complications,
              cdm$complications_hospital,
              cdm$complications_primary_care,
              name = "complications")
  }
