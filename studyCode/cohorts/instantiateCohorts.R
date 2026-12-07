
codes <- importCodelist(here::here("..", "diagnosticsCode", "cohorts", "codelists"))

# hip fx -----
cdm$hip_fx  <- conceptCohort(cdm = cdm,
                             conceptSet = codes[stringr::str_detect(names(codes), "hip_fx")],
                             name = "hip_fx",
                             exit = "event_start_date")

# procedures ----
cdm$procedures  <- conceptCohort(cdm = cdm,
                             conceptSet = codes[stringr::str_detect(names(codes), "hemi|hip_replacement|fixation")],
                             name = "procedures",
                             exit = "event_start_date")


#
# hemi
cdm$hemi <- cdm$procedures |>
  subsetCohorts(name = "hemi")


cdm$hemi <- cdm$procedures |>
  requireIsFirstEntry() |>
  requireCohortIntersect(targetCohortTable = "hip_fx",
                         window = c(-3, 0)) |>
  requirePriorObservation(365) |>
  requireAge(c(18, Inf))



# complications -----
cdm$stroke  <- conceptCohort(cdm = cdm,
                             conceptSet = codes[stringr::str_detect(names(codes), "stroke")],
                             name = "stroke",
                             exit = "event_start_date")

if(stringr::str_detect(tolower(cdmName(cdm)),"aurum")){
  cdm$stroke_hospital  <- conceptCohort(cdm = cdm,
                               conceptSet = codes[stringr::str_detect(names(codes), "stroke")],
                               name = "stroke_hospital",
                               exit = "event_start_date",
                               typeConceptId = 32829)
  attr(cdm$stroke_hospital, "cohort_set") <- attr(cdm$stroke_hospital, "cohort_set") |>
    mutate(cohort_name = paste0(cohort_name, "_in_hospital"))

  cdm$stroke_primary_care  <- conceptCohort(cdm = cdm,
                                        conceptSet = codes[stringr::str_detect(names(codes), "stroke")],
                                        name = "stroke_primary_care",
                                        exit = "event_start_date",
                                        typeConceptId = 32840)
  attr(cdm$stroke_primary_care, "cohort_set") <- attr(cdm$stroke_primary_care, "cohort_set") |>
    mutate(cohort_name = paste0(cohort_name, "_in_primary_care"))

  cdm <- bind(cdm$stroke,
              cdm$stroke_hospital,
              cdm$stroke_primary_care,
              name = "stroke")
  }
