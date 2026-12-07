
# hip fx
# overall, intracapsular,
hip_fx_neck_of_femur_codes <- 433856
hip_fx_pertrochanteric_fracture_codes <- 4015503
hip_fx_codes <- c(433856, 4015503)

# procedure codes
hemi_codes <- c(4290407, # maps from W46.1 (Primary prosthetic replacement of head of femur using cement)
                4077078, # maps from W47.1 (Primary prosthetic replacement of head of femur not using cement)
                44514853 # W48.1 (Primary prosthetic replacement of head of femur NEC)
)
hemi_cemented_codes <- 4290407
hemi_uncemented_codes <- 4077078

# standard codes
fixation_opcs4 <- c("W19.1", "W19.2", "W19.4", "W19.5",
                    "W20.1", "W20.4",
                    "W23.1", "W23.2",
                    "W24.1", "W24.2", "W24.4", "W24.5", "W24.6", "W24.7")
fixation_codes <- c(cdm$concept |>
  filter(concept_code %in% fixation_opcs4) |>
  filter(standard_concept == "S") |>
  pull(concept_id),
cdm$concept |>
  filter(concept_code %in% fixation_opcs4) |>
  filter(is.na(standard_concept) |  standard_concept != "S") |>
  select(concept_id) |>
  left_join(cdm$concept_relationship |>
              filter(relationship_id == "maps to"),
            by = c("concept_id" = "concept_id_1")) |>
  pull(concept_id_2)) |>
  unique()

fixation_screw_opcs4 <- c("W24.1","W24.4","W24.5","W24.6","W24.7",
                          "W23.2","W19.1","W19.4","W19.5",
                          "W20.1","W20.4")
fixation_screw_codes <- c(cdm$concept |>
                      filter(concept_code %in% fixation_screw_opcs4) |>
                      filter(standard_concept == "S") |>
                      pull(concept_id),
                    cdm$concept |>
                      filter(concept_code %in% fixation_screw_opcs4) |>
                      filter(is.na(standard_concept) |  standard_concept != "S") |>
                      select(concept_id) |>
                      left_join(cdm$concept_relationship |>
                                  filter(relationship_id == "maps to"),
                                by = c("concept_id" = "concept_id_1")) |>
                      pull(concept_id_2)) |>
  unique()

fixation_nail_opcs4 <- c("W23.1", "W24.2", "W19.2")
fixation_nail_codes <- c(cdm$concept |>
                      filter(concept_code %in% fixation_nail_opcs4) |>
                      filter(standard_concept == "S") |>
                      pull(concept_id),
                    cdm$concept |>
                      filter(concept_code %in% fixation_nail_opcs4) |>
                      filter(is.na(standard_concept) |  standard_concept != "S") |>
                      select(concept_id) |>
                      left_join(cdm$concept_relationship |>
                                  filter(relationship_id == "maps to"),
                                by = c("concept_id" = "concept_id_1")) |>
                      pull(concept_id_2)) |>
  unique()

# export codelists
list(hip_fx = hip_fx_codes,
     hip_fx_neck_of_femur = hip_fx_neck_of_femur_codes,
     hip_fx_pertrochanteric_fracture = hip_fx_pertrochanteric_fracture_codes,
     hemi = hemi_codes,
     hemi_cemented = hemi_cemented_codes,
     hemi_uncemented = hemi_uncemented_codes,
     hip_replacement = hip_replacement_codes,
     fixation = fixation_codes,
     fixation_screw = fixation_screw_codes,
     fixation_nail = fixation_nail_codes
     ) |>
  newCodelist() |>
  exportCodelist(here::here("cohorts","codelists"), type = "csv")



