
# Check codeToRun inputs ----
validateCdmArgument(
  cdm = cdm,
  requiredTables = c("person", "observation_period", "condition_occurrence",
                     "drug_exposure", "concept")
)
assertNumeric(min_cell_count)

# Define analysis settings -----
results_folder <- here("results")
study_period <- c(as.Date("2008-01-01"), as.Date(NA))

# Initialise list to store results as we go -----
results <- list()

# Create a log file ----
createLogFile(logFile = file.path(results_folder, "log_{date}_{time}"))
logMessage("LOG CREATED")

# CDM summary -----
results[["snapshot"]] <- summariseOmopSnapshot(cdm)
results[["obs_period"]] <- summariseObservationPeriod(cdm)

# Instantiate study cohorts ----
logMessage("Instantiating study cohorts")
source(here("cohorts", "instantiateCohorts.R"))
logMessage("Study cohorts instantiated")

# Cohort counts and attrition ----
results[["counts_hemi"]] <- summariseCohortCount(cdm$hemi)
results[["counts_hip_replacement"]] <- summariseCohortCount(cdm$hip_replacement)
results[["counts_fixation"]] <- summariseCohortCount(cdm$fixation)
results[["counts_complications"]] <- summariseCohortCount(cdm$complications)
results[["counts_hip_fx"]] <- summariseCohortCount(cdm$hip_fx)

results[["attrition_hemi"]] <- summariseCohortAttrition(cdm$hemi)
results[["attrition_hip_replacement"]] <- summariseCohortAttrition(cdm$hip_replacement)
results[["attrition_fixation"]] <- summariseCohortAttrition(cdm$fixation)
results[["attrition_complications"]] <- summariseCohortAttrition(cdm$complications)
results[["attrition_hip_fx"]] <- summariseCohortAttrition(cdm$hip_fx)

# Run analyses ----
logMessage("Run study analyses")
source(here("analyses", "incidence.R"))
source(here("analyses", "cohortCharacteristics.R"))
source(here("analyses", "cohortSurvival.R"))
logMessage("Analyses finished")

# Finish ----
results <- bind(results)
exportSummarisedResult(
  result = results,
  minCellCount = min_cell_count,
  fileName = "results_{cdm_name}_{date}.csv",
  path = results_folder
)

cli_inform(c(v = "Study finished"))
