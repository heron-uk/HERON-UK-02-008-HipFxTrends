

cdm <- generateDenominatorCohortSet(cdm,
                                    name = "denom",
                                    cohortDateRange = study_period,
                                    daysPriorObservation = 365
                                    # ,
                                    # ageGroup = list(c(50,59),
                                    #                 c(60,69),
                                    #                 c(70, 79),
                                    #                 c(80, 89),
                                    #                 c(90, 150))
)
results[["incidence_hemi"]] <- estimateIncidence(cdm,
                                            "denom",
                                            "hemi")
results[["incidence_hip_replacement"]] <- estimateIncidence(cdm,
                                                 "denom",
                                                 "hip_replacement")
results[["incidence_fixation"]] <- estimateIncidence(cdm,
                                                 "denom",
                                                 "fixation")

