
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


# dementia

# cvd

# frail (yes/no)

results[["incidence"]] <- estimateIncidence(cdm,
                                            "denom",
                                            "hemi_outcome")

library(ggplot2)
plotIncidence(results[["incidence"]],
              facet = "denominator_age_group",
              colour = "outcome_cohort_name",
              line = TRUE, ribbon = TRUE) +
  facet_grid(vars(denominator_age_group),
             scale = "free_y") +
  theme(legend.position = "top",
        legend.title = element_blank())
