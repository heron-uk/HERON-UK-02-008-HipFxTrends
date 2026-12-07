
codes <- importCodelist(here::here("cohorts", "codelists"))

# hip fx -----
cdm$diagnoses <- conceptCohort(cdm,
                            conceptSet = codes[c("hip_fx")],
                            name = "diagnoses",
                            exit = "event_start_date")

# procedures -----
cdm$procedures <- conceptCohort(cdm,
                          conceptSet = codes[str_detect(names(codes),
                                                        "hemi|hip_replacement|hip_revision")],
                          name = "procedures",
                          exit = "event_start_date")

# stroke  -----
cdm$stroke <- conceptCohort(cdm,
                                conceptSet = codes[stringr::str_detect(names(codes), "stroke|ischaemic|tia")],
                                name = "stroke",
                                exit = "event_start_date")

# AKI  -----
cdm$aki <- conceptCohort(cdm,
                            conceptSet = codes[stringr::str_detect(names(codes), "aki_")],
                            name = "aki",
                            exit = "event_start_date")

# bind -----
cdm <- bind(cdm$diagnoses,
            cdm$procedures,
            cdm$stroke,
            cdm$aki,
            name = "study_cohorts")

