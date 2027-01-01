
############################################################
# JinHuaNSICU Research Project
# Stage 1: Database Inspection and Initial Cohort Construction
# Dataset: medical_record_front_page
############################################################


##############################
# SECTION 1: Load packages
##############################

library(dplyr)


##############################
# SECTION 2: Initial database inspection
##############################

# 2.1 Dataset dimensions
dim(medical_record_front_page)

# 2.2 Column names
names(medical_record_front_page)

# 2.3 Dataset structure
glimpse(medical_record_front_page)

# 2.4 Total records
nrow(medical_record_front_page)

# 2.5 Unique patients
n_distinct(medical_record_front_page$subject_id)

# 2.6 Unique hospital admissions
n_distinct(medical_record_front_page$hadm_id)

# 2.7 Duplicate admission IDs
sum(duplicated(
  medical_record_front_page$hadm_id
))

# 2.8 Age distribution
summary(medical_record_front_page$age)

# 2.9 Admission year distribution
table(
  medical_record_front_page$year,
  useNA = "ifany"
)

# 2.10 Missing values by column
colSums(is.na(medical_record_front_page))

# 2.11 Admission department distribution
table(
  medical_record_front_page$admission_department_en,
  useNA = "ifany"
)

# 2.12 Discharge department distribution
table(
  medical_record_front_page$discharge_department_en,
  useNA = "ifany"
)


##############################
# SECTION 3: Neurosurgical admissions
##############################

# Identify all neurosurgical admissions

neurosurgery_admissions <- subset(
  medical_record_front_page,
  admission_department_en == "Neurosurgery"
)

# Summary of neurosurgical admissions

cat("\nNEUROSURGERY ADMISSIONS\n")

cat(
  "Total records:",
  nrow(neurosurgery_admissions),
  "\n"
)

cat(
  "Unique admissions:",
  n_distinct(neurosurgery_admissions$hadm_id),
  "\n"
)

cat(
  "Unique patients:",
  n_distinct(neurosurgery_admissions$subject_id),
  "\n"
)


##############################
# SECTION 4: Adult neurosurgical cohort
##############################

# Apply adult eligibility criterion (age >= 18)

adult_neurosurgery <- subset(
  neurosurgery_admissions,
  age >= 18
)

# Calculate adult cohort characteristics

cat("\nADULT NEUROSURGICAL COHORT\n")

cat(
  "Total records:",
  nrow(adult_neurosurgery),
  "\n"
)

cat(
  "Unique admissions:",
  n_distinct(adult_neurosurgery$hadm_id),
  "\n"
)

cat(
  "Unique patients:",
  n_distinct(adult_neurosurgery$subject_id),
  "\n"
)


##############################
# SECTION 5: Repeat admission analysis
##############################

# Check missing patient IDs

sum(is.na(adult_neurosurgery$subject_id))

# Count admissions per patient

patient_counts <- table(
  adult_neurosurgery$subject_id
)

# Distribution of admissions per patient

repeat_admission_summary <- as.data.frame(
  table(as.integer(patient_counts))
)

# Rename columns

names(repeat_admission_summary) <- c(
  "Number_of_Admissions",
  "Number_of_Patients"
)

# Display repeat admission distribution

cat("\nREPEAT ADMISSION DISTRIBUTION\n")

print(repeat_admission_summary)

# Verify total number of patients

cat(
  "Total patients represented:",
  sum(repeat_admission_summary$Number_of_Patients),
  "\n"
)




############################################################
# END OF STAGE 1
############################################################

