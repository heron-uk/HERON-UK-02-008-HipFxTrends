
# diagnoses
hip_fx_codes <- CodelistGenerator::getDescendants(cdm, 433856) |>
  pull(concept_id)

# procedure codes
hemi_codes <- c(4290407, # maps from W46.1 (Primary prosthetic replacement of head of femur using cement)
                4077078, # maps from W47.1 (Primary prosthetic replacement of head of femur not using cement)
                44514853 # W48.1 (Primary prosthetic replacement of head of femur NEC)
)
hemi_cemented_codes <- 4290407
hemi_uncemented_codes <- 4077078

hemi_revision_codes <- c(4079261, # Revision cemented hemiarthroplasty of hip
                         4079263) # Revision of prosthetic replacement of head of femur not using cement
hemi_cemented_revision_codes <- 4079261
hemi_uncemented_revision_codes <- 4079263

hip_replacement_codes <- CodelistGenerator::getDescendants(cdm, 4203771) |>
  filter(str_detect(concept_name, regex("revision", ignore_case = TRUE), negate = TRUE)) |>
  filter(str_detect(concept_name, regex("conversion of previous hip surgery", ignore_case = TRUE), negate = TRUE)) |>
  pull(concept_id)
hip_revision_codes <- CodelistGenerator::getDescendants(cdm, 4090926) |>
  pull(concept_id)

# export codelists
list(hip_fx = hip_fx_codes,
     hemi = hemi_codes,
     hemi_cemented = hemi_cemented_codes,
     hemi_uncemented = hemi_uncemented_codes,
     hemi_revision = hemi_revision_codes,
     hemi_cemented_revision = hemi_cemented_revision_codes,
     hemi_uncemented_revision = hemi_uncemented_revision_codes,
     hip_replacement = hip_replacement_codes,
     hip_revision = hip_revision_codes) |>
  newCodelist() |>
  exportCodelist(here::here("cohorts","codelists"), type = "csv")





