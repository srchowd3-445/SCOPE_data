-- item_id: row_2 | csv_row_number: 2 | source_dataset: original_367
-- question: In Small Cell Lung trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung';

-- item_id: row_3 | csv_row_number: 3 | source_dataset: original_367
-- question: In Esophageal/GEJ trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ';

-- item_id: row_4 | csv_row_number: 4 | source_dataset: original_367
-- question: In Prostate trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate';

-- item_id: row_5 | csv_row_number: 5 | source_dataset: original_367
-- question: For Avelumab trials in Multiple Myeloma, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Avelumab' AND "Cancer type" = 'Multiple Myeloma';

-- item_id: row_6 | csv_row_number: 6 | source_dataset: original_367
-- question: In NSCLC studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'NSCLC' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_8 | csv_row_number: 7 | source_dataset: original_367
-- question: For Atezolizumab trials, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab';

-- item_id: row_11 | csv_row_number: 8 | source_dataset: original_367
-- question: For Nivolumab, Ipilimumab trials in Hodgkin Lymphoma, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Nivolumab, Ipilimumab' AND "Cancer type" = 'Hodgkin Lymphoma';

-- item_id: row_14 | csv_row_number: 9 | source_dataset: original_367
-- question: For Durvalumab, Tremelimumab trials in Head and Neck, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Durvalumab, Tremelimumab' AND "Cancer type" = 'Head and Neck';

-- item_id: row_16 | csv_row_number: 10 | source_dataset: original_367
-- question: In Head and Neck trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck';

-- item_id: row_17 | csv_row_number: 11 | source_dataset: original_367
-- question: For Atezolizumab trials in Pancreatic, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab' AND "Cancer type" = 'Pancreatic';

-- item_id: row_20 | csv_row_number: 12 | source_dataset: original_367
-- question: In Mesothelioma trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma';

-- item_id: row_21 | csv_row_number: 13 | source_dataset: original_367
-- question: For Chemotherapy trials in Melanoma, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Chemotherapy' AND "Cancer type" = 'Melanoma';

-- item_id: row_22 | csv_row_number: 14 | source_dataset: original_367
-- question: In Esophageal/GEJ combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_23 | csv_row_number: 15 | source_dataset: original_367
-- question: In Hodgkin Lymphoma trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Hodgkin Lymphoma';

-- item_id: row_24 | csv_row_number: 16 | source_dataset: original_367
-- question: In NSCLC trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'NSCLC' AND "Control arm" = 'Chemo';

-- item_id: row_25 | csv_row_number: 17 | source_dataset: original_367
-- question: In Melanoma trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma';

-- item_id: row_26 | csv_row_number: 18 | source_dataset: original_367
-- question: In Small Cell Lung Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung' AND "Trial phase" = 'Phase 3';

-- item_id: row_27 | csv_row_number: 19 | source_dataset: original_367
-- question: In Renal cell Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell' AND "Trial phase" = 'Phase 3';

-- item_id: row_28 | csv_row_number: 20 | source_dataset: original_367
-- question: In Breast trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Breast';

-- item_id: row_29 | csv_row_number: 21 | source_dataset: original_367
-- question: In Colorectal trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal';

-- item_id: row_31 | csv_row_number: 22 | source_dataset: original_367
-- question: In Head and Neck studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_33 | csv_row_number: 23 | source_dataset: original_367
-- question: In Urothelial Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Urothelial' AND "Trial phase" = 'Phase 3';

-- item_id: row_34 | csv_row_number: 24 | source_dataset: original_367
-- question: In Bladder trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder';

-- item_id: row_35 | csv_row_number: 25 | source_dataset: original_367
-- question: In Pancreatic trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic';

-- item_id: row_36 | csv_row_number: 26 | source_dataset: original_367
-- question: In Gastric/GEJ trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ';

-- item_id: row_37 | csv_row_number: 27 | source_dataset: original_367
-- question: In Gastric/GEJ combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_38 | csv_row_number: 28 | source_dataset: original_367
-- question: In Hepatocellular trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular';

-- item_id: row_40 | csv_row_number: 29 | source_dataset: original_367
-- question: For trials retrieved, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE "Year" >= 2015;

-- item_id: row_41 | csv_row_number: 30 | source_dataset: original_367
-- question: In Hodgkin Lymphoma trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Hodgkin Lymphoma';

-- item_id: row_42 | csv_row_number: 31 | source_dataset: original_367
-- question: In Head and Neck trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck';

-- item_id: row_44 | csv_row_number: 32 | source_dataset: original_367
-- question: In Esophageal/GEJ Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ' AND "Trial phase" = 'Phase 2';

-- item_id: row_45 | csv_row_number: 33 | source_dataset: original_367
-- question: In melanoma trials using ICI plus BRAFi+MEKi, list the BRAF and MEK inhibitors used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma' AND "Type of combination" = 'ICI+BRAFi+MEKi';

-- item_id: row_46 | csv_row_number: 34 | source_dataset: original_367
-- question: In Hepatocellular studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_47 | csv_row_number: 35 | source_dataset: original_367
-- question: For Avelumab trials, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE "Name of ICI" = 'Avelumab';

-- item_id: row_48 | csv_row_number: 36 | source_dataset: original_367
-- question: In Melanoma Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma' AND "Trial phase" = 'Phase 2';

-- item_id: row_50 | csv_row_number: 37 | source_dataset: original_367
-- question: In Mesothelioma Phase 3 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma' AND "Trial phase" = 'Phase 3';

-- item_id: row_51 | csv_row_number: 38 | source_dataset: original_367
-- question: In Hodgkin Lymphoma trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Hodgkin Lymphoma';

-- item_id: row_53 | csv_row_number: 39 | source_dataset: original_367
-- question: In Multiple Myeloma Phase 3 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma' AND "Trial phase" = 'Phase 3';

-- item_id: row_56 | csv_row_number: 40 | source_dataset: original_367
-- question: In Multiple Myeloma trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma';

-- item_id: row_57 | csv_row_number: 41 | source_dataset: original_367
-- question: For Durvalumab, Tremelimumab trials, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE "Name of ICI" = 'Durvalumab, Tremelimumab';

-- item_id: row_58 | csv_row_number: 42 | source_dataset: original_367
-- question: In Melanoma combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_60 | csv_row_number: 43 | source_dataset: original_367
-- question: In Gastric/GEJ trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ';

-- item_id: row_62 | csv_row_number: 44 | source_dataset: original_367
-- question: In Bladder trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder';

-- item_id: row_64 | csv_row_number: 45 | source_dataset: original_367
-- question: In Colorectal trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal';

-- item_id: row_65 | csv_row_number: 46 | source_dataset: original_367
-- question: In Renal cell trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell';

-- item_id: row_66 | csv_row_number: 47 | source_dataset: original_367
-- question: In Colorectal Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal' AND "Trial phase" = 'Phase 2';

-- item_id: row_67 | csv_row_number: 48 | source_dataset: original_367
-- question: In NSCLC trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'NSCLC';

-- item_id: row_68 | csv_row_number: 49 | source_dataset: original_367
-- question: In Bladder trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder';

-- item_id: row_69 | csv_row_number: 50 | source_dataset: original_367
-- question: In Prostate studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_70 | csv_row_number: 51 | source_dataset: original_367
-- question: In Mesothelioma trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma';

-- item_id: row_71 | csv_row_number: 52 | source_dataset: original_367
-- question: In Bladder trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder';

-- item_id: row_72 | csv_row_number: 53 | source_dataset: original_367
-- question: For Brentuximab-vedotin trials in Breast, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Brentuximab-vedotin' AND "Cancer type" = 'Breast';

-- item_id: row_73 | csv_row_number: 54 | source_dataset: original_367
-- question: In Mesothelioma trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma';

-- item_id: row_74 | csv_row_number: 55 | source_dataset: original_367
-- question: In Renal cell studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_75 | csv_row_number: 56 | source_dataset: original_367
-- question: In Colorectal trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal';

-- item_id: row_76 | csv_row_number: 57 | source_dataset: original_367
-- question: In Melanoma trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_78 | csv_row_number: 58 | source_dataset: original_367
-- question: In Pancreatic trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic';

-- item_id: row_79 | csv_row_number: 59 | source_dataset: original_367
-- question: In Pancreatic trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic';

-- item_id: row_80 | csv_row_number: 60 | source_dataset: original_367
-- question: In Head and Neck combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_81 | csv_row_number: 61 | source_dataset: original_367
-- question: For Avelumab trials, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE "Name of ICI" = 'Avelumab';

-- item_id: row_82 | csv_row_number: 62 | source_dataset: original_367
-- question: In Colorectal trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal';

-- item_id: row_83 | csv_row_number: 63 | source_dataset: original_367
-- question: In Multiple Myeloma trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma';

-- item_id: row_84 | csv_row_number: 64 | source_dataset: original_367
-- question: In Gastric/GEJ Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ' AND "Trial phase" = 'Phase 2';

-- item_id: row_85 | csv_row_number: 65 | source_dataset: original_367
-- question: In Esophageal/GEJ trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ' AND "Control arm" = 'Chemo';

-- item_id: row_86 | csv_row_number: 66 | source_dataset: original_367
-- question: In Esophageal/GEJ trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ';

-- item_id: row_87 | csv_row_number: 67 | source_dataset: original_367
-- question: In Head and Neck trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck';

-- item_id: row_88 | csv_row_number: 68 | source_dataset: original_367
-- question: In Renal cell trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_89 | csv_row_number: 69 | source_dataset: original_367
-- question: For Tremelimumab trials, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE "Name of ICI" = 'Tremelimumab';

-- item_id: row_91 | csv_row_number: 70 | source_dataset: original_367
-- question: In Gastric/GEJ trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_92 | csv_row_number: 71 | source_dataset: original_367
-- question: In Mesothelioma trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma';

-- item_id: row_93 | csv_row_number: 72 | source_dataset: original_367
-- question: In NSCLC trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'NSCLC';

-- item_id: row_94 | csv_row_number: 73 | source_dataset: original_367
-- question: For Nivolumab, Ipilimumab trials, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE "Name of ICI" = 'Nivolumab, Ipilimumab';

-- item_id: row_95 | csv_row_number: 74 | source_dataset: original_367
-- question: In Small Cell Lung trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_96 | csv_row_number: 75 | source_dataset: original_367
-- question: In Prostate combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_97 | csv_row_number: 76 | source_dataset: original_367
-- question: For Nivolumab, Ipilimumab trials in Colorectal, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Nivolumab, Ipilimumab' AND "Cancer type" = 'Colorectal';

-- item_id: row_98 | csv_row_number: 77 | source_dataset: original_367
-- question: In Mesothelioma trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma' AND "Control arm" = 'Chemo';

-- item_id: row_99 | csv_row_number: 78 | source_dataset: original_367
-- question: In Breast trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Breast';

-- item_id: row_100 | csv_row_number: 79 | source_dataset: original_367
-- question: In Small Cell Lung trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung' AND "Control arm" = 'Chemo';

-- item_id: row_101 | csv_row_number: 80 | source_dataset: original_367
-- question: In NSCLC Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'NSCLC' AND "Trial phase" = 'Phase 3';

-- item_id: row_102 | csv_row_number: 81 | source_dataset: original_367
-- question: In renal cell carcinoma studies using ICI+Anti-VEGF, list the specific anti-VEGF agent(s) from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell' AND "Type of combination" = 'ICI+Anti-VEGF';

-- item_id: row_103 | csv_row_number: 82 | source_dataset: original_367
-- question: In Gastric/GEJ Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ' AND "Trial phase" = 'Phase 3';

-- item_id: row_104 | csv_row_number: 83 | source_dataset: original_367
-- question: In Renal cell trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell';

-- item_id: row_105 | csv_row_number: 84 | source_dataset: original_367
-- question: In Pancreatic trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic';

-- item_id: row_106 | csv_row_number: 85 | source_dataset: original_367
-- question: In Small Cell Lung trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung';

-- item_id: row_107 | csv_row_number: 86 | source_dataset: original_367
-- question: For Atezolizumab trials, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab';

-- item_id: row_108 | csv_row_number: 87 | source_dataset: original_367
-- question: For Chemotherapy trials, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE "Name of ICI" = 'Chemotherapy';

-- item_id: row_110 | csv_row_number: 88 | source_dataset: original_367
-- question: In Renal cell trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell' AND "Control arm" = 'Chemo';

-- item_id: row_111 | csv_row_number: 89 | source_dataset: original_367
-- question: In Urothelial trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Urothelial';

-- item_id: row_114 | csv_row_number: 90 | source_dataset: original_367
-- question: In Pancreatic trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic' AND "Control arm" = 'Chemo';

-- item_id: row_115 | csv_row_number: 91 | source_dataset: original_367
-- question: In Gastric/GEJ trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ' AND "Control arm" = 'Chemo';

-- item_id: row_116 | csv_row_number: 92 | source_dataset: original_367
-- question: In Hepatocellular trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular';

-- item_id: row_117 | csv_row_number: 93 | source_dataset: original_367
-- question: For Chemotherapy trials, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE "Name of ICI" = 'Chemotherapy';

-- item_id: row_118 | csv_row_number: 94 | source_dataset: original_367
-- question: In Small Cell Lung Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung' AND "Trial phase" = 'Phase 2';

-- item_id: row_119 | csv_row_number: 95 | source_dataset: original_367
-- question: In Urothelial trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Urothelial';

-- item_id: row_120 | csv_row_number: 96 | source_dataset: original_367
-- question: For Nivolumab, Ipilimumab trials in NSCLC, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Nivolumab, Ipilimumab' AND "Cancer type" = 'NSCLC';

-- item_id: row_121 | csv_row_number: 97 | source_dataset: original_367
-- question: In Hepatocellular trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular';

-- item_id: row_123 | csv_row_number: 98 | source_dataset: original_367
-- question: For Tremelimumab combination therapy trials, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Name of ICI" = 'Tremelimumab' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_124 | csv_row_number: 99 | source_dataset: original_367
-- question: For Ipilimumab trials in Esophageal/GEJ, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Ipilimumab' AND "Cancer type" = 'Esophageal/GEJ';

-- item_id: row_125 | csv_row_number: 100 | source_dataset: original_367
-- question: In Hodgkin Lymphoma trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Hodgkin Lymphoma';

-- item_id: row_126 | csv_row_number: 101 | source_dataset: original_367
-- question: In Breast trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Breast';

-- item_id: row_128 | csv_row_number: 102 | source_dataset: original_367
-- question: In NSCLC trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'NSCLC';

-- item_id: row_129 | csv_row_number: 103 | source_dataset: original_367
-- question: In Melanoma Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma' AND "Trial phase" = 'Phase 3';

-- item_id: row_130 | csv_row_number: 104 | source_dataset: original_367
-- question: For Ipilimumab trials, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE "Name of ICI" = 'Ipilimumab';

-- item_id: row_131 | csv_row_number: 105 | source_dataset: original_367
-- question: In Multiple Myeloma trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma';

-- item_id: row_132 | csv_row_number: 106 | source_dataset: original_367
-- question: In NSCLC combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'NSCLC' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_134 | csv_row_number: 107 | source_dataset: original_367
-- question: In Melanoma trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma';

-- item_id: row_136 | csv_row_number: 108 | source_dataset: original_367
-- question: In Non-Small Cell Lung studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Non-Small Cell Lung' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_137 | csv_row_number: 109 | source_dataset: original_367
-- question: In Hodgkin Lymphoma trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Hodgkin Lymphoma';

-- item_id: row_138 | csv_row_number: 110 | source_dataset: original_367
-- question: In Breast trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Breast';

-- item_id: row_139 | csv_row_number: 111 | source_dataset: original_367
-- question: For Avelumab trials in Head and Neck, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Avelumab' AND "Cancer type" = 'Head and Neck';

-- item_id: row_142 | csv_row_number: 112 | source_dataset: original_367
-- question: For Atezolizumab+Trastuzumab emtansine+Placebo trials, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab+Trastuzumab emtansine+Placebo';

-- item_id: row_143 | csv_row_number: 113 | source_dataset: original_367
-- question: In Prostate trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate';

-- item_id: row_144 | csv_row_number: 114 | source_dataset: original_367
-- question: In Non-Small Cell Lung trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Non-Small Cell Lung';

-- item_id: row_145 | csv_row_number: 115 | source_dataset: original_367
-- question: In Renal cell combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_148 | csv_row_number: 116 | source_dataset: original_367
-- question: In Head and Neck Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck' AND "Trial phase" = 'Phase 3';

-- item_id: row_149 | csv_row_number: 117 | source_dataset: original_367
-- question: In Melanoma trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma';

-- item_id: row_150 | csv_row_number: 118 | source_dataset: original_367
-- question: In Mesothelioma trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma';

-- item_id: row_151 | csv_row_number: 119 | source_dataset: original_367
-- question: In Prostate trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate' AND "Control arm" = 'Chemo';

-- item_id: row_152 | csv_row_number: 120 | source_dataset: original_367
-- question: In Prostate trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate';

-- item_id: row_153 | csv_row_number: 121 | source_dataset: original_367
-- question: For Atezolizumab combination therapy trials, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_154 | csv_row_number: 122 | source_dataset: original_367
-- question: In Head and Neck Phase 3 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck' AND "Trial phase" = 'Phase 3';

-- item_id: row_155 | csv_row_number: 123 | source_dataset: original_367
-- question: In Head and Neck trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck';

-- item_id: row_156 | csv_row_number: 124 | source_dataset: original_367
-- question: In Multiple Myeloma trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_157 | csv_row_number: 125 | source_dataset: original_367
-- question: In Pancreatic Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic' AND "Trial phase" = 'Phase 3';

-- item_id: row_158 | csv_row_number: 126 | source_dataset: original_367
-- question: In Non-Small Cell Lung combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Non-Small Cell Lung' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_160 | csv_row_number: 127 | source_dataset: original_367
-- question: In Colorectal trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal';

-- item_id: row_161 | csv_row_number: 128 | source_dataset: original_367
-- question: In Renal cell trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell';

-- item_id: row_162 | csv_row_number: 129 | source_dataset: original_367
-- question: For Brentuximab-vedotin trials, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE "Name of ICI" = 'Brentuximab-vedotin';

-- item_id: row_163 | csv_row_number: 130 | source_dataset: original_367
-- question: In Melanoma trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma';

-- item_id: row_164 | csv_row_number: 131 | source_dataset: original_367
-- question: For Pembrolizumab trials in Head and Neck, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Pembrolizumab' AND "Cancer type" = 'Head and Neck';

-- item_id: row_165 | csv_row_number: 132 | source_dataset: original_367
-- question: In Small Cell Lung trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung';

-- item_id: row_168 | csv_row_number: 133 | source_dataset: original_367
-- question: For Atezolizumab+Trastuzumab emtansine+Placebo trials in Non-Small Cell Lung, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab+Trastuzumab emtansine+Placebo' AND "Cancer type" = 'Non-Small Cell Lung';

-- item_id: row_170 | csv_row_number: 134 | source_dataset: original_367
-- question: For Pembrolizumab combination therapy trials, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Name of ICI" = 'Pembrolizumab' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_171 | csv_row_number: 135 | source_dataset: original_367
-- question: For Ipilimumab trials, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE "Name of ICI" = 'Ipilimumab';

-- item_id: row_172 | csv_row_number: 136 | source_dataset: original_367
-- question: In Non-Small Cell Lung trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Non-Small Cell Lung' AND "Control arm" = 'Chemo';

-- item_id: row_173 | csv_row_number: 137 | source_dataset: original_367
-- question: For Durvalumab trials, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE "Name of ICI" = 'Durvalumab';

-- item_id: row_175 | csv_row_number: 138 | source_dataset: original_367
-- question: In Pancreatic trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic';

-- item_id: row_176 | csv_row_number: 139 | source_dataset: original_367
-- question: In Urothelial trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Urothelial';

-- item_id: row_179 | csv_row_number: 140 | source_dataset: original_367
-- question: In Gastric/GEJ trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ';

-- item_id: row_180 | csv_row_number: 141 | source_dataset: original_367
-- question: In Mesothelioma trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma';

-- item_id: row_182 | csv_row_number: 142 | source_dataset: original_367
-- question: In Hodgkin Lymphoma trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Hodgkin Lymphoma';

-- item_id: row_185 | csv_row_number: 143 | source_dataset: original_367
-- question: In Breast trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Breast';

-- item_id: row_186 | csv_row_number: 144 | source_dataset: original_367
-- question: In Hepatocellular trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular';

-- item_id: row_187 | csv_row_number: 145 | source_dataset: original_367
-- question: In Colorectal combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_189 | csv_row_number: 146 | source_dataset: original_367
-- question: In Multiple Myeloma trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma';

-- item_id: row_191 | csv_row_number: 147 | source_dataset: original_367
-- question: For Brentuximab-vedotin trials, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE "Name of ICI" = 'Brentuximab-vedotin';

-- item_id: row_193 | csv_row_number: 148 | source_dataset: original_367
-- question: In Hepatocellular trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular';

-- item_id: row_195 | csv_row_number: 149 | source_dataset: original_367
-- question: For Atezolizumab trials in Breast, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab' AND "Cancer type" = 'Breast';

-- item_id: row_196 | csv_row_number: 150 | source_dataset: original_367
-- question: For Chemotherapy combination therapy trials, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Name of ICI" = 'Chemotherapy' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_197 | csv_row_number: 151 | source_dataset: original_367
-- question: For Durvalumab combination therapy trials, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Name of ICI" = 'Durvalumab' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_198 | csv_row_number: 152 | source_dataset: original_367
-- question: In NSCLC trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'NSCLC';

-- item_id: row_200 | csv_row_number: 153 | source_dataset: original_367
-- question: In Multiple Myeloma trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma' AND "Control arm" = 'Chemo';

-- item_id: row_201 | csv_row_number: 154 | source_dataset: original_367
-- question: In Renal cell Phase 3 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell' AND "Trial phase" = 'Phase 3';

-- item_id: row_203 | csv_row_number: 155 | source_dataset: original_367
-- question: In Prostate trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate';

-- item_id: row_204 | csv_row_number: 156 | source_dataset: original_367
-- question: In Prostate trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate';

-- item_id: row_205 | csv_row_number: 157 | source_dataset: original_367
-- question: In Urothelial trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Urothelial';

-- item_id: row_206 | csv_row_number: 158 | source_dataset: original_367
-- question: For Durvalumab, Tremelimumab trials in Hepatocellular, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Durvalumab, Tremelimumab' AND "Cancer type" = 'Hepatocellular';

-- item_id: row_207 | csv_row_number: 159 | source_dataset: original_367
-- question: In Melanoma trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma' AND "Control arm" = 'Chemo';

-- item_id: row_209 | csv_row_number: 160 | source_dataset: original_367
-- question: In Prostate trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate';

-- item_id: row_210 | csv_row_number: 161 | source_dataset: original_367
-- question: In Gastric/GEJ trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ';

-- item_id: row_211 | csv_row_number: 162 | source_dataset: original_367
-- question: In Urothelial studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Urothelial' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_213 | csv_row_number: 163 | source_dataset: original_367
-- question: In Renal cell trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell';

-- item_id: row_215 | csv_row_number: 164 | source_dataset: original_367
-- question: In Colorectal trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal';

-- item_id: row_216 | csv_row_number: 165 | source_dataset: original_367
-- question: In Bladder trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder';

-- item_id: row_217 | csv_row_number: 166 | source_dataset: original_367
-- question: In Breast trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Breast';

-- item_id: row_218 | csv_row_number: 167 | source_dataset: original_367
-- question: In Colorectal trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal';

-- item_id: row_219 | csv_row_number: 168 | source_dataset: original_367
-- question: In Esophageal/GEJ studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_220 | csv_row_number: 169 | source_dataset: original_367
-- question: For Durvalumab trials, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE "Name of ICI" = 'Durvalumab';

-- item_id: row_221 | csv_row_number: 170 | source_dataset: original_367
-- question: In Mesothelioma Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma' AND "Trial phase" = 'Phase 2';

-- item_id: row_223 | csv_row_number: 171 | source_dataset: original_367
-- question: For Nivolumab trials, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE "Name of ICI" = 'Nivolumab';

-- item_id: row_224 | csv_row_number: 172 | source_dataset: original_367
-- question: For Durvalumab trials, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE "Name of ICI" = 'Durvalumab';

-- item_id: row_225 | csv_row_number: 173 | source_dataset: original_367
-- question: For Atezolizumab+Trastuzumab emtansine+Placebo trials in Small Cell Lung, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab+Trastuzumab emtansine+Placebo' AND "Cancer type" = 'Small Cell Lung';

-- item_id: row_227 | csv_row_number: 174 | source_dataset: original_367
-- question: In Hepatocellular Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular' AND "Trial phase" = 'Phase 2';

-- item_id: row_228 | csv_row_number: 175 | source_dataset: original_367
-- question: In Breast trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Breast';

-- item_id: row_229 | csv_row_number: 176 | source_dataset: original_367
-- question: In Gastric/GEJ trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ';

-- item_id: row_230 | csv_row_number: 177 | source_dataset: original_367
-- question: In Gastric/GEJ trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ';

-- item_id: row_232 | csv_row_number: 178 | source_dataset: original_367
-- question: In Esophageal/GEJ trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ';

-- item_id: row_233 | csv_row_number: 179 | source_dataset: original_367
-- question: In Melanoma trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma';

-- item_id: row_236 | csv_row_number: 180 | source_dataset: original_367
-- question: In Multiple Myeloma combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_237 | csv_row_number: 181 | source_dataset: original_367
-- question: In Renal cell Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell' AND "Trial phase" = 'Phase 2';

-- item_id: row_238 | csv_row_number: 182 | source_dataset: original_367
-- question: In Breast combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Breast' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_239 | csv_row_number: 183 | source_dataset: original_367
-- question: In Hodgkin Lymphoma studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Hodgkin Lymphoma' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_241 | csv_row_number: 184 | source_dataset: original_367
-- question: In Multiple Myeloma Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma' AND "Trial phase" = 'Phase 2';

-- item_id: row_242 | csv_row_number: 185 | source_dataset: original_367
-- question: In Head and Neck trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck';

-- item_id: row_244 | csv_row_number: 186 | source_dataset: original_367
-- question: In Multiple Myeloma trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma';

-- item_id: row_245 | csv_row_number: 187 | source_dataset: original_367
-- question: In Prostate Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate' AND "Trial phase" = 'Phase 3';

-- item_id: row_246 | csv_row_number: 188 | source_dataset: original_367
-- question: In Colorectal studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_247 | csv_row_number: 189 | source_dataset: original_367
-- question: For Cemiplimab trials, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE "Name of ICI" = 'Cemiplimab';

-- item_id: row_248 | csv_row_number: 190 | source_dataset: original_367
-- question: In Renal cell trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell';

-- item_id: row_249 | csv_row_number: 191 | source_dataset: original_367
-- question: In Non-Small Cell Lung Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Non-Small Cell Lung' AND "Trial phase" = 'Phase 2';

-- item_id: row_250 | csv_row_number: 192 | source_dataset: original_367
-- question: In Hepatocellular trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular';

-- item_id: row_251 | csv_row_number: 193 | source_dataset: original_367
-- question: In Mesothelioma combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_252 | csv_row_number: 194 | source_dataset: original_367
-- question: In Hodgkin Lymphoma trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Hodgkin Lymphoma' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_253 | csv_row_number: 195 | source_dataset: original_367
-- question: For Nivolumab trials in Pancreatic, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Nivolumab' AND "Cancer type" = 'Pancreatic';

-- item_id: row_254 | csv_row_number: 196 | source_dataset: original_367
-- question: In NSCLC trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'NSCLC';

-- item_id: row_255 | csv_row_number: 197 | source_dataset: original_367
-- question: For Cemiplimab trials, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE "Name of ICI" = 'Cemiplimab';

-- item_id: row_256 | csv_row_number: 198 | source_dataset: original_367
-- question: In Renal cell trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell';

-- item_id: row_258 | csv_row_number: 199 | source_dataset: original_367
-- question: In Hepatocellular Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular' AND "Trial phase" = 'Phase 3';

-- item_id: row_261 | csv_row_number: 200 | source_dataset: original_367
-- question: In Hepatocellular trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular';

-- item_id: row_262 | csv_row_number: 201 | source_dataset: original_367
-- question: For Tremelimumab trials, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE "Name of ICI" = 'Tremelimumab';

-- item_id: row_264 | csv_row_number: 202 | source_dataset: original_367
-- question: For Ipilimumab trials, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE "Name of ICI" = 'Ipilimumab';

-- item_id: row_265 | csv_row_number: 203 | source_dataset: original_367
-- question: For Durvalumab trials in Renal cell, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Durvalumab' AND "Cancer type" = 'Renal cell';

-- item_id: row_266 | csv_row_number: 204 | source_dataset: original_367
-- question: In Pancreatic trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic';

-- item_id: row_267 | csv_row_number: 205 | source_dataset: original_367
-- question: In Esophageal/GEJ Phase 3 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ' AND "Trial phase" = 'Phase 3';

-- item_id: row_268 | csv_row_number: 206 | source_dataset: original_367
-- question: In Esophageal/GEJ trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ';

-- item_id: row_269 | csv_row_number: 207 | source_dataset: original_367
-- question: For Nivolumab, Ipilimumab trials, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE "Name of ICI" = 'Nivolumab, Ipilimumab';

-- item_id: row_270 | csv_row_number: 208 | source_dataset: original_367
-- question: In Hodgkin Lymphoma trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Hodgkin Lymphoma' AND "Control arm" = 'Chemo';

-- item_id: row_272 | csv_row_number: 209 | source_dataset: original_367
-- question: In Breast Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Breast' AND "Trial phase" = 'Phase 2';

-- item_id: row_273 | csv_row_number: 210 | source_dataset: original_367
-- question: In Non-Small Cell Lung trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Non-Small Cell Lung';

-- item_id: row_274 | csv_row_number: 211 | source_dataset: original_367
-- question: For Brentuximab-vedotin combination therapy trials, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Name of ICI" = 'Brentuximab-vedotin' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_276 | csv_row_number: 212 | source_dataset: original_367
-- question: In Head and Neck trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_277 | csv_row_number: 213 | source_dataset: original_367
-- question: In Gastric/GEJ Phase 3 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ' AND "Trial phase" = 'Phase 3';

-- item_id: row_278 | csv_row_number: 214 | source_dataset: original_367
-- question: For Ipilimumab combination therapy trials, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Name of ICI" = 'Ipilimumab' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_279 | csv_row_number: 215 | source_dataset: original_367
-- question: In Pancreatic trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_280 | csv_row_number: 216 | source_dataset: original_367
-- question: In Small Cell Lung trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung';

-- item_id: row_282 | csv_row_number: 217 | source_dataset: original_367
-- question: In Non-Small Cell Lung trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Non-Small Cell Lung' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_283 | csv_row_number: 218 | source_dataset: original_367
-- question: For Atezolizumab+Trastuzumab emtansine+Placebo trials, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab+Trastuzumab emtansine+Placebo';

-- item_id: row_286 | csv_row_number: 219 | source_dataset: original_367
-- question: For Nivolumab trials in Mesothelioma, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Nivolumab' AND "Cancer type" = 'Mesothelioma';

-- item_id: row_287 | csv_row_number: 220 | source_dataset: original_367
-- question: In NSCLC trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'NSCLC';

-- item_id: row_288 | csv_row_number: 221 | source_dataset: original_367
-- question: For Nivolumab, Ipilimumab combination therapy trials, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Name of ICI" = 'Nivolumab, Ipilimumab' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_289 | csv_row_number: 222 | source_dataset: original_367
-- question: In Urothelial trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Urothelial';

-- item_id: row_290 | csv_row_number: 223 | source_dataset: original_367
-- question: In Bladder trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder' AND "Control arm" = 'Chemo';

-- item_id: row_293 | csv_row_number: 224 | source_dataset: original_367
-- question: For Brentuximab-vedotin trials, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE "Name of ICI" = 'Brentuximab-vedotin';

-- item_id: row_294 | csv_row_number: 225 | source_dataset: original_367
-- question: For Cemiplimab trials, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE "Name of ICI" = 'Cemiplimab';

-- item_id: row_295 | csv_row_number: 226 | source_dataset: original_367
-- question: In Prostate trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate';

-- item_id: row_297 | csv_row_number: 227 | source_dataset: original_367
-- question: In Esophageal/GEJ trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ';

-- item_id: row_299 | csv_row_number: 228 | source_dataset: original_367
-- question: In Urothelial combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Urothelial' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_300 | csv_row_number: 229 | source_dataset: original_367
-- question: For Nivolumab trials, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE "Name of ICI" = 'Nivolumab';

-- item_id: row_302 | csv_row_number: 230 | source_dataset: original_367
-- question: In Non-Small Cell Lung trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Non-Small Cell Lung';

-- item_id: row_303 | csv_row_number: 231 | source_dataset: original_367
-- question: In Breast trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Breast';

-- item_id: row_305 | csv_row_number: 232 | source_dataset: original_367
-- question: In Small Cell Lung trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung';

-- item_id: row_309 | csv_row_number: 233 | source_dataset: original_367
-- question: In Breast studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Breast' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_310 | csv_row_number: 234 | source_dataset: original_367
-- question: In Urothelial trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Urothelial';

-- item_id: row_311 | csv_row_number: 235 | source_dataset: original_367
-- question: For Pembrolizumab trials in Melanoma, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Pembrolizumab' AND "Cancer type" = 'Melanoma';

-- item_id: row_312 | csv_row_number: 236 | source_dataset: original_367
-- question: In Bladder trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder';

-- item_id: row_314 | csv_row_number: 237 | source_dataset: original_367
-- question: In Breast trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Breast' AND "Control arm" = 'Chemo';

-- item_id: row_315 | csv_row_number: 238 | source_dataset: original_367
-- question: For Cemiplimab combination therapy trials, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Name of ICI" = 'Cemiplimab' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_317 | csv_row_number: 239 | source_dataset: original_367
-- question: In Pancreatic Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic' AND "Trial phase" = 'Phase 2';

-- item_id: row_319 | csv_row_number: 240 | source_dataset: original_367
-- question: In Colorectal trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_320 | csv_row_number: 241 | source_dataset: original_367
-- question: For Atezolizumab trials in Multiple Myeloma, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab' AND "Cancer type" = 'Multiple Myeloma';

-- item_id: row_321 | csv_row_number: 242 | source_dataset: original_367
-- question: In NSCLC trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'NSCLC';

-- item_id: row_324 | csv_row_number: 243 | source_dataset: original_367
-- question: In Esophageal/GEJ trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ';

-- item_id: row_325 | csv_row_number: 244 | source_dataset: original_367
-- question: In Bladder Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder' AND "Trial phase" = 'Phase 2';

-- item_id: row_326 | csv_row_number: 245 | source_dataset: original_367
-- question: For Tremelimumab trials, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE "Name of ICI" = 'Tremelimumab';

-- item_id: row_327 | csv_row_number: 246 | source_dataset: original_367
-- question: In Urothelial trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Urothelial';

-- item_id: row_328 | csv_row_number: 247 | source_dataset: original_367
-- question: In Multiple Myeloma Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma' AND "Trial phase" = 'Phase 3';

-- item_id: row_329 | csv_row_number: 248 | source_dataset: original_367
-- question: In Melanoma trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma';

-- item_id: row_335 | csv_row_number: 249 | source_dataset: original_367
-- question: In Melanoma trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma';

-- item_id: row_336 | csv_row_number: 250 | source_dataset: original_367
-- question: In Non-Small Cell Lung trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Non-Small Cell Lung';

-- item_id: row_338 | csv_row_number: 251 | source_dataset: original_367
-- question: In Mesothelioma trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma';

-- item_id: row_339 | csv_row_number: 252 | source_dataset: original_367
-- question: In Esophageal/GEJ trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ';

-- item_id: row_340 | csv_row_number: 253 | source_dataset: original_367
-- question: For Atezolizumab trials in Non-Small Cell Lung, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab' AND "Cancer type" = 'Non-Small Cell Lung';

-- item_id: row_342 | csv_row_number: 254 | source_dataset: original_367
-- question: For Pembrolizumab trials in NSCLC, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Pembrolizumab' AND "Cancer type" = 'NSCLC';

-- item_id: row_343 | csv_row_number: 255 | source_dataset: original_367
-- question: In Small Cell Lung trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung';

-- item_id: row_346 | csv_row_number: 256 | source_dataset: original_367
-- question: In NSCLC trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'NSCLC';

-- item_id: row_347 | csv_row_number: 257 | source_dataset: original_367
-- question: In Non-Small Cell Lung Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Non-Small Cell Lung' AND "Trial phase" = 'Phase 3';

-- item_id: row_349 | csv_row_number: 258 | source_dataset: original_367
-- question: In Esophageal/GEJ trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ';

-- item_id: row_350 | csv_row_number: 259 | source_dataset: original_367
-- question: For Atezolizumab trials, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab';

-- item_id: row_353 | csv_row_number: 260 | source_dataset: original_367
-- question: In Pancreatic studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_356 | csv_row_number: 261 | source_dataset: original_367
-- question: For Tremelimumab trials in Non-Small Cell Lung, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Tremelimumab' AND "Cancer type" = 'Non-Small Cell Lung';

-- item_id: row_357 | csv_row_number: 262 | source_dataset: original_367
-- question: For Atezolizumab+Trastuzumab emtansine+Placebo trials, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab+Trastuzumab emtansine+Placebo';

-- item_id: row_360 | csv_row_number: 263 | source_dataset: original_367
-- question: For Tremelimumab trials in Renal cell, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Tremelimumab' AND "Cancer type" = 'Renal cell';

-- item_id: row_362 | csv_row_number: 264 | source_dataset: original_367
-- question: In Head and Neck trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck';

-- item_id: row_363 | csv_row_number: 265 | source_dataset: original_367
-- question: In Breast trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Breast' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_364 | csv_row_number: 266 | source_dataset: original_367
-- question: In Pancreatic trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic';

-- item_id: row_365 | csv_row_number: 267 | source_dataset: original_367
-- question: For Durvalumab, Tremelimumab combination therapy trials, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Name of ICI" = 'Durvalumab, Tremelimumab' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_366 | csv_row_number: 268 | source_dataset: original_367
-- question: In Hodgkin Lymphoma combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Hodgkin Lymphoma' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_367 | csv_row_number: 269 | source_dataset: original_367
-- question: For Atezolizumab+Trastuzumab emtansine+Placebo combination therapy trials, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab+Trastuzumab emtansine+Placebo' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_368 | csv_row_number: 270 | source_dataset: original_367
-- question: For Nivolumab, Ipilimumab trials, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE "Name of ICI" = 'Nivolumab, Ipilimumab';

-- item_id: row_369 | csv_row_number: 271 | source_dataset: original_367
-- question: In Urothelial trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Urothelial' AND "Control arm" = 'Chemo';

-- item_id: row_370 | csv_row_number: 272 | source_dataset: original_367
-- question: For Atezolizumab+Trastuzumab emtansine+Placebo trials in Hodgkin Lymphoma, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab+Trastuzumab emtansine+Placebo' AND "Cancer type" = 'Hodgkin Lymphoma';

-- item_id: row_371 | csv_row_number: 273 | source_dataset: original_367
-- question: In Small Cell Lung trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung';

-- item_id: row_372 | csv_row_number: 274 | source_dataset: original_367
-- question: In Mesothelioma studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_374 | csv_row_number: 275 | source_dataset: original_367
-- question: In Pancreatic combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_375 | csv_row_number: 276 | source_dataset: original_367
-- question: In Hodgkin Lymphoma Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Hodgkin Lymphoma' AND "Trial phase" = 'Phase 3';

-- item_id: row_377 | csv_row_number: 277 | source_dataset: original_367
-- question: In Urothelial trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Urothelial' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_379 | csv_row_number: 278 | source_dataset: original_367
-- question: In Renal cell trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell';

-- item_id: row_380 | csv_row_number: 279 | source_dataset: original_367
-- question: In Hepatocellular trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular';

-- item_id: row_381 | csv_row_number: 280 | source_dataset: original_367
-- question: In Esophageal/GEJ trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_383 | csv_row_number: 281 | source_dataset: original_367
-- question: In Bladder trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder';

-- item_id: row_384 | csv_row_number: 282 | source_dataset: original_367
-- question: In Head and Neck Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck' AND "Trial phase" = 'Phase 2';

-- item_id: row_385 | csv_row_number: 283 | source_dataset: original_367
-- question: In Small Cell Lung combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_387 | csv_row_number: 284 | source_dataset: original_367
-- question: In Head and Neck trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck';

-- item_id: row_389 | csv_row_number: 285 | source_dataset: original_367
-- question: In Bladder trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder';

-- item_id: row_390 | csv_row_number: 286 | source_dataset: original_367
-- question: In Prostate trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate';

-- item_id: row_391 | csv_row_number: 287 | source_dataset: original_367
-- question: In Small Cell Lung Phase 3 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung' AND "Trial phase" = 'Phase 3';

-- item_id: row_392 | csv_row_number: 288 | source_dataset: original_367
-- question: For Pembrolizumab trials, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE "Name of ICI" = 'Pembrolizumab';

-- item_id: row_393 | csv_row_number: 289 | source_dataset: original_367
-- question: For Avelumab trials in Mesothelioma, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Avelumab' AND "Cancer type" = 'Mesothelioma';

-- item_id: row_394 | csv_row_number: 290 | source_dataset: original_367
-- question: In Head and Neck trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck';

-- item_id: row_395 | csv_row_number: 291 | source_dataset: original_367
-- question: In Head and Neck trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck';

-- item_id: row_397 | csv_row_number: 292 | source_dataset: original_367
-- question: In Mesothelioma trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_398 | csv_row_number: 293 | source_dataset: original_367
-- question: In Melanoma trials, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma';

-- item_id: row_399 | csv_row_number: 294 | source_dataset: original_367
-- question: For Brentuximab-vedotin trials in Hodgkin Lymphoma, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Brentuximab-vedotin' AND "Cancer type" = 'Hodgkin Lymphoma';

-- item_id: row_400 | csv_row_number: 295 | source_dataset: original_367
-- question: For Pembrolizumab trials, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE "Name of ICI" = 'Pembrolizumab';

-- item_id: row_401 | csv_row_number: 296 | source_dataset: original_367
-- question: In Multiple Myeloma studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_402 | csv_row_number: 297 | source_dataset: original_367
-- question: For Atezolizumab+Trastuzumab emtansine+Placebo trials in Mesothelioma, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab+Trastuzumab emtansine+Placebo' AND "Cancer type" = 'Mesothelioma';

-- item_id: row_403 | csv_row_number: 298 | source_dataset: original_367
-- question: In Gastric/GEJ trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ';

-- item_id: row_404 | csv_row_number: 299 | source_dataset: original_367
-- question: For Brentuximab-vedotin trials in Hepatocellular, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Brentuximab-vedotin' AND "Cancer type" = 'Hepatocellular';

-- item_id: row_405 | csv_row_number: 300 | source_dataset: original_367
-- question: For Chemotherapy trials, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE "Name of ICI" = 'Chemotherapy';

-- item_id: row_406 | csv_row_number: 301 | source_dataset: original_367
-- question: For Durvalumab trials in Small Cell Lung, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Durvalumab' AND "Cancer type" = 'Small Cell Lung';

-- item_id: row_407 | csv_row_number: 302 | source_dataset: original_367
-- question: In Melanoma studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_408 | csv_row_number: 303 | source_dataset: original_367
-- question: In Bladder trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_409 | csv_row_number: 304 | source_dataset: original_367
-- question: In Small Cell Lung trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung';

-- item_id: row_410 | csv_row_number: 305 | source_dataset: original_367
-- question: For Avelumab trials in Urothelial, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Avelumab' AND "Cancer type" = 'Urothelial';

-- item_id: row_411 | csv_row_number: 306 | source_dataset: original_367
-- question: In Hodgkin Lymphoma Phase 3 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Hodgkin Lymphoma' AND "Trial phase" = 'Phase 3';

-- item_id: row_412 | csv_row_number: 307 | source_dataset: original_367
-- question: In Pancreatic trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic';

-- item_id: row_414 | csv_row_number: 308 | source_dataset: original_367
-- question: In Melanoma Phase 3 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma' AND "Trial phase" = 'Phase 3';

-- item_id: row_415 | csv_row_number: 309 | source_dataset: original_367
-- question: For Durvalumab, Tremelimumab trials, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE "Name of ICI" = 'Durvalumab, Tremelimumab';

-- item_id: row_416 | csv_row_number: 310 | source_dataset: original_367
-- question: In Hepatocellular trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular' AND "Control arm" = 'Chemo';

-- item_id: row_418 | csv_row_number: 311 | source_dataset: original_367
-- question: In Hodgkin Lymphoma trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Hodgkin Lymphoma';

-- item_id: row_420 | csv_row_number: 312 | source_dataset: original_367
-- question: For Durvalumab, Tremelimumab trials, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE "Name of ICI" = 'Durvalumab, Tremelimumab';

-- item_id: row_421 | csv_row_number: 313 | source_dataset: original_367
-- question: In Bladder Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder' AND "Trial phase" = 'Phase 3';

-- item_id: row_422 | csv_row_number: 314 | source_dataset: original_367
-- question: For Avelumab combination therapy trials, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Name of ICI" = 'Avelumab' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_423 | csv_row_number: 315 | source_dataset: original_367
-- question: In Non-Small Cell Lung trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Non-Small Cell Lung';

-- item_id: row_424 | csv_row_number: 316 | source_dataset: original_367
-- question: In Head and Neck trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Head and Neck' AND "Control arm" = 'Chemo';

-- item_id: row_425 | csv_row_number: 317 | source_dataset: original_367
-- question: In Pancreatic trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic';

-- item_id: row_426 | csv_row_number: 318 | source_dataset: original_367
-- question: In Prostate Phase 2 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate' AND "Trial phase" = 'Phase 2';

-- item_id: row_427 | csv_row_number: 319 | source_dataset: original_367
-- question: For Avelumab trials in Prostate, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Avelumab' AND "Cancer type" = 'Prostate';

-- item_id: row_428 | csv_row_number: 320 | source_dataset: original_367
-- question: For Cemiplimab trials in Breast, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Cemiplimab' AND "Cancer type" = 'Breast';

-- item_id: row_429 | csv_row_number: 321 | source_dataset: original_367
-- question: In Hepatocellular trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_431 | csv_row_number: 322 | source_dataset: original_367
-- question: In Hodgkin Lymphoma trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Hodgkin Lymphoma';

-- item_id: row_432 | csv_row_number: 323 | source_dataset: original_367
-- question: In Colorectal trials with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal' AND "Control arm" = 'Chemo';

-- item_id: row_434 | csv_row_number: 324 | source_dataset: original_367
-- question: In Non-Small Cell Lung trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Non-Small Cell Lung';

-- item_id: row_435 | csv_row_number: 325 | source_dataset: original_367
-- question: In Bladder studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_436 | csv_row_number: 326 | source_dataset: original_367
-- question: In Urothelial trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Urothelial';

-- item_id: row_437 | csv_row_number: 327 | source_dataset: original_367
-- question: In Multiple Myeloma trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma';

-- item_id: row_438 | csv_row_number: 328 | source_dataset: original_367
-- question: In Gastric/GEJ trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ';

-- item_id: row_442 | csv_row_number: 329 | source_dataset: original_367
-- question: In Multiple Myeloma trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma';

-- item_id: row_443 | csv_row_number: 330 | source_dataset: original_367
-- question: In Colorectal Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal' AND "Trial phase" = 'Phase 3';

-- item_id: row_444 | csv_row_number: 331 | source_dataset: original_367
-- question: For Durvalumab trials in Breast, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Durvalumab' AND "Cancer type" = 'Breast';

-- item_id: row_447 | csv_row_number: 332 | source_dataset: original_367
-- question: In Non-Small Cell Lung trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Non-Small Cell Lung';

-- item_id: row_448 | csv_row_number: 333 | source_dataset: original_367
-- question: For Nivolumab trials, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE "Name of ICI" = 'Nivolumab';

-- item_id: row_450 | csv_row_number: 334 | source_dataset: original_367
-- question: In Prostate trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_451 | csv_row_number: 335 | source_dataset: original_367
-- question: In Colorectal Phase 3 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal' AND "Trial phase" = 'Phase 3';

-- item_id: row_452 | csv_row_number: 336 | source_dataset: original_367
-- question: In Mesothelioma Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma' AND "Trial phase" = 'Phase 3';

-- item_id: row_455 | csv_row_number: 337 | source_dataset: original_367
-- question: For Avelumab trials in Pancreatic, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Avelumab' AND "Cancer type" = 'Pancreatic';

-- item_id: row_456 | csv_row_number: 338 | source_dataset: original_367
-- question: In NSCLC trials, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE "Cancer type" = 'NSCLC';

-- item_id: row_457 | csv_row_number: 339 | source_dataset: original_367
-- question: In Colorectal trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Colorectal';

-- item_id: row_459 | csv_row_number: 340 | source_dataset: original_367
-- question: In Renal cell trials, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE "Cancer type" = 'Renal cell';

-- item_id: row_461 | csv_row_number: 341 | source_dataset: original_367
-- question: In Bladder Phase 3 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder' AND "Trial phase" = 'Phase 3';

-- item_id: row_463 | csv_row_number: 342 | source_dataset: original_367
-- question: For Durvalumab trials in Head and Neck, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Durvalumab' AND "Cancer type" = 'Head and Neck';

-- item_id: row_464 | csv_row_number: 343 | source_dataset: original_367
-- question: In Breast Phase 3 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Breast' AND "Trial phase" = 'Phase 3';

-- item_id: row_466 | csv_row_number: 344 | source_dataset: original_367
-- question: For Pembrolizumab trials, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE "Name of ICI" = 'Pembrolizumab';

-- item_id: row_469 | csv_row_number: 345 | source_dataset: original_367
-- question: In Multiple Myeloma trials, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma';

-- item_id: row_471 | csv_row_number: 346 | source_dataset: original_367
-- question: In NSCLC trials with PD-L1 agents included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE "Cancer type" = 'NSCLC' AND "Class of ICI" = 'PD-L1' AND "Included in MA" = 'Yes';

-- item_id: row_472 | csv_row_number: 347 | source_dataset: original_367
-- question: In Non-Small Cell Lung trials, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE "Cancer type" = 'Non-Small Cell Lung';

-- item_id: row_473 | csv_row_number: 348 | source_dataset: original_367
-- question: In Mesothelioma trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Mesothelioma';

-- item_id: row_475 | csv_row_number: 349 | source_dataset: original_367
-- question: In Small Cell Lung studies using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Cancer type" = 'Small Cell Lung' AND "Type of combination" = 'ICI+TKI';

-- item_id: row_476 | csv_row_number: 350 | source_dataset: original_367
-- question: For Avelumab trials, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE "Name of ICI" = 'Avelumab';

-- item_id: row_477 | csv_row_number: 351 | source_dataset: original_367
-- question: For Nivolumab, Ipilimumab trials in Mesothelioma, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Nivolumab, Ipilimumab' AND "Cancer type" = 'Mesothelioma';

-- item_id: row_479 | csv_row_number: 352 | source_dataset: original_367
-- question: In Melanoma trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Melanoma';

-- item_id: row_480 | csv_row_number: 353 | source_dataset: original_367
-- question: In Multiple Myeloma trials, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE "Cancer type" = 'Multiple Myeloma';

-- item_id: row_482 | csv_row_number: 354 | source_dataset: original_367
-- question: For Brentuximab-vedotin trials in Esophageal/GEJ, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Brentuximab-vedotin' AND "Cancer type" = 'Esophageal/GEJ';

-- item_id: row_483 | csv_row_number: 355 | source_dataset: original_367
-- question: For Brentuximab-vedotin trials in Multiple Myeloma, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Brentuximab-vedotin' AND "Cancer type" = 'Multiple Myeloma';

-- item_id: row_484 | csv_row_number: 356 | source_dataset: original_367
-- question: In Prostate trials, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE "Cancer type" = 'Prostate';

-- item_id: row_485 | csv_row_number: 357 | source_dataset: original_367
-- question: In Hepatocellular combination therapy trials, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_488 | csv_row_number: 358 | source_dataset: original_367
-- question: In Hepatocellular Phase 3 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Hepatocellular' AND "Trial phase" = 'Phase 3';

-- item_id: row_489 | csv_row_number: 359 | source_dataset: original_367
-- question: For Avelumab trials in Bladder, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Avelumab' AND "Cancer type" = 'Bladder';

-- item_id: row_490 | csv_row_number: 360 | source_dataset: original_367
-- question: In Breast Phase 3 trials, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE "Cancer type" = 'Breast' AND "Trial phase" = 'Phase 3';

-- item_id: row_493 | csv_row_number: 361 | source_dataset: original_367
-- question: For Cemiplimab trials in Hodgkin Lymphoma, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Cemiplimab' AND "Cancer type" = 'Hodgkin Lymphoma';

-- item_id: row_494 | csv_row_number: 362 | source_dataset: original_367
-- question: In Pancreatic Phase 3 trials, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Pancreatic' AND "Trial phase" = 'Phase 3';

-- item_id: row_496 | csv_row_number: 363 | source_dataset: original_367
-- question: For Nivolumab combination therapy trials, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE "Name of ICI" = 'Nivolumab' AND "Monotherapy/combination" = 'Combination';

-- item_id: row_497 | csv_row_number: 364 | source_dataset: original_367
-- question: In Esophageal/GEJ trials, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE "Cancer type" = 'Esophageal/GEJ';

-- item_id: row_498 | csv_row_number: 365 | source_dataset: original_367
-- question: For Atezolizumab trials in Head and Neck, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Atezolizumab' AND "Cancer type" = 'Head and Neck';

-- item_id: row_499 | csv_row_number: 366 | source_dataset: original_367
-- question: For Ipilimumab trials in NSCLC, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE "Name of ICI" = 'Ipilimumab' AND "Cancer type" = 'NSCLC';

-- item_id: row_500 | csv_row_number: 367 | source_dataset: original_367
-- question: In Bladder trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Bladder';

-- item_id: row_501 | csv_row_number: 368 | source_dataset: original_367
-- question: In Gastric/GEJ trials, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE "Cancer type" = 'Gastric/GEJ';

-- item_id: gen_row_369 | csv_row_number: 369 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_370 | csv_row_number: 370 | source_dataset: generated_additional
-- question: For Pembrolizumab trials using ICI+Chemo included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_371 | csv_row_number: 371 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_372 | csv_row_number: 372 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_373 | csv_row_number: 373 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_374 | csv_row_number: 374 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_375 | csv_row_number: 375 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_376 | csv_row_number: 376 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_377 | csv_row_number: 377 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_378 | csv_row_number: 378 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_379 | csv_row_number: 379 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_380 | csv_row_number: 380 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_381 | csv_row_number: 381 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_382 | csv_row_number: 382 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_383 | csv_row_number: 383 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_384 | csv_row_number: 384 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_385 | csv_row_number: 385 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_386 | csv_row_number: 386 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_387 | csv_row_number: 387 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 using monotherapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_388 | csv_row_number: 388 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 using monotherapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_389 | csv_row_number: 389 | source_dataset: generated_additional
-- question: For Pembrolizumab trials using ICI+Chemo included in the meta-analysis, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_390 | csv_row_number: 390 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_391 | csv_row_number: 391 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_392 | csv_row_number: 392 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_393 | csv_row_number: 393 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_394 | csv_row_number: 394 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_395 | csv_row_number: 395 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 for Pembrolizumab using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_396 | csv_row_number: 396 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab using ICI plus BRAFi+MEKi, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_397 | csv_row_number: 397 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab using ICI plus BRAFi+MEKi, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_398 | csv_row_number: 398 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 using ICI+Anti-VEGF included in the meta-analysis, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_399 | csv_row_number: 399 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 using ICI+MEKi, list the MEK inhibitor(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+MEKi';

-- item_id: gen_row_400 | csv_row_number: 400 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_401 | csv_row_number: 401 | source_dataset: generated_additional
-- question: In Phase 3 trials using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_402 | csv_row_number: 402 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_403 | csv_row_number: 403 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_404 | csv_row_number: 404 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_405 | csv_row_number: 405 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_406 | csv_row_number: 406 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_407 | csv_row_number: 407 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_408 | csv_row_number: 408 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_409 | csv_row_number: 409 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_410 | csv_row_number: 410 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_411 | csv_row_number: 411 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_412 | csv_row_number: 412 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_413 | csv_row_number: 413 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_414 | csv_row_number: 414 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_415 | csv_row_number: 415 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_416 | csv_row_number: 416 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_417 | csv_row_number: 417 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_418 | csv_row_number: 418 | source_dataset: generated_additional
-- question: In Head and Neck trials using monotherapy included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy';

-- item_id: gen_row_419 | csv_row_number: 419 | source_dataset: generated_additional
-- question: In Head and Neck trials using monotherapy included in the meta-analysis, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy';

-- item_id: gen_row_420 | csv_row_number: 420 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab included in the meta-analysis, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_421 | csv_row_number: 421 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_422 | csv_row_number: 422 | source_dataset: generated_additional
-- question: For Pembrolizumab trials using ICI+Chemo included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_423 | csv_row_number: 423 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_424 | csv_row_number: 424 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_425 | csv_row_number: 425 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_426 | csv_row_number: 426 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 for Avelumab using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Name of ICI", '')) = 'Avelumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_427 | csv_row_number: 427 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 using ICI plus BRAFi+MEKi included in the meta-analysis, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_428 | csv_row_number: 428 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 using ICI plus BRAFi+MEKi included in the meta-analysis, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_429 | csv_row_number: 429 | source_dataset: generated_additional
-- question: In Hepatocellular trials for Atezolizumab using ICI+Anti-VEGF included in the meta-analysis, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Hepatocellular' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_430 | csv_row_number: 430 | source_dataset: generated_additional
-- question: In Colorectal trials for Atezolizumab using ICI+MEKi, list the MEK inhibitor(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Colorectal' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+MEKi';

-- item_id: gen_row_431 | csv_row_number: 431 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_432 | csv_row_number: 432 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 using ICI+TKI, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_433 | csv_row_number: 433 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_434 | csv_row_number: 434 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_435 | csv_row_number: 435 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_436 | csv_row_number: 436 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_437 | csv_row_number: 437 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_438 | csv_row_number: 438 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_439 | csv_row_number: 439 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_440 | csv_row_number: 440 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_441 | csv_row_number: 441 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_442 | csv_row_number: 442 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_443 | csv_row_number: 443 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_444 | csv_row_number: 444 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_445 | csv_row_number: 445 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_446 | csv_row_number: 446 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_447 | csv_row_number: 447 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_448 | csv_row_number: 448 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_449 | csv_row_number: 449 | source_dataset: generated_additional
-- question: In Renal cell trials using combination therapy included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination';

-- item_id: gen_row_450 | csv_row_number: 450 | source_dataset: generated_additional
-- question: In Renal cell trials using combination therapy included in the meta-analysis, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination';

-- item_id: gen_row_451 | csv_row_number: 451 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_452 | csv_row_number: 452 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_453 | csv_row_number: 453 | source_dataset: generated_additional
-- question: In Phase 3 trials using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_454 | csv_row_number: 454 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_455 | csv_row_number: 455 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_456 | csv_row_number: 456 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_457 | csv_row_number: 457 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 using ICI+TKI included in the meta-analysis, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_458 | csv_row_number: 458 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 using ICI plus BRAFi+MEKi included in the meta-analysis, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_459 | csv_row_number: 459 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 using ICI plus BRAFi+MEKi included in the meta-analysis, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_460 | csv_row_number: 460 | source_dataset: generated_additional
-- question: In Hepatocellular trials in Phase 3 for Atezolizumab using ICI+Anti-VEGF, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Hepatocellular' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_461 | csv_row_number: 461 | source_dataset: generated_additional
-- question: In Colorectal trials in Phase 3 for Atezolizumab using ICI+MEKi, list the MEK inhibitor(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Colorectal' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+MEKi';

-- item_id: gen_row_462 | csv_row_number: 462 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_463 | csv_row_number: 463 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 using combination therapy included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_464 | csv_row_number: 464 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_465 | csv_row_number: 465 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_466 | csv_row_number: 466 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_467 | csv_row_number: 467 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_468 | csv_row_number: 468 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_469 | csv_row_number: 469 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_470 | csv_row_number: 470 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_471 | csv_row_number: 471 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_472 | csv_row_number: 472 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_473 | csv_row_number: 473 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_474 | csv_row_number: 474 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_475 | csv_row_number: 475 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_476 | csv_row_number: 476 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_477 | csv_row_number: 477 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_478 | csv_row_number: 478 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_479 | csv_row_number: 479 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_480 | csv_row_number: 480 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 using combination therapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_481 | csv_row_number: 481 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 using combination therapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_482 | csv_row_number: 482 | source_dataset: generated_additional
-- question: In Phase 3 trials using ICI+Chemo, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_483 | csv_row_number: 483 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_484 | csv_row_number: 484 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_485 | csv_row_number: 485 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_486 | csv_row_number: 486 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_487 | csv_row_number: 487 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_488 | csv_row_number: 488 | source_dataset: generated_additional
-- question: For Avelumab trials in Phase 3 using ICI+TKI included in the meta-analysis, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Avelumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_489 | csv_row_number: 489 | source_dataset: generated_additional
-- question: In Melanoma trials for Atezolizumab using ICI plus BRAFi+MEKi included in the meta-analysis, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_490 | csv_row_number: 490 | source_dataset: generated_additional
-- question: In Melanoma trials for Atezolizumab using ICI plus BRAFi+MEKi included in the meta-analysis, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_491 | csv_row_number: 491 | source_dataset: generated_additional
-- question: In Hepatocellular trials in Phase 3 using ICI+Anti-VEGF included in the meta-analysis, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Hepatocellular' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_492 | csv_row_number: 492 | source_dataset: generated_additional
-- question: In Colorectal trials in Phase 3 using ICI+MEKi, list the MEK inhibitor(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Colorectal' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+MEKi';

-- item_id: gen_row_493 | csv_row_number: 493 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_494 | csv_row_number: 494 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_495 | csv_row_number: 495 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_496 | csv_row_number: 496 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_497 | csv_row_number: 497 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_498 | csv_row_number: 498 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_499 | csv_row_number: 499 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_500 | csv_row_number: 500 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_501 | csv_row_number: 501 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_502 | csv_row_number: 502 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_503 | csv_row_number: 503 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_504 | csv_row_number: 504 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_505 | csv_row_number: 505 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_506 | csv_row_number: 506 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_507 | csv_row_number: 507 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_508 | csv_row_number: 508 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_509 | csv_row_number: 509 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_510 | csv_row_number: 510 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_511 | csv_row_number: 511 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 using monotherapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_512 | csv_row_number: 512 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 using monotherapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_513 | csv_row_number: 513 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 using ICI+TKI, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_514 | csv_row_number: 514 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_515 | csv_row_number: 515 | source_dataset: generated_additional
-- question: In Small Cell Lung trials using ICI+Chemo included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_516 | csv_row_number: 516 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_517 | csv_row_number: 517 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_518 | csv_row_number: 518 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_519 | csv_row_number: 519 | source_dataset: generated_additional
-- question: For Avelumab trials in Phase 3 using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Avelumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_520 | csv_row_number: 520 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab using ICI plus BRAFi+MEKi included in the meta-analysis, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_521 | csv_row_number: 521 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab using ICI plus BRAFi+MEKi included in the meta-analysis, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_522 | csv_row_number: 522 | source_dataset: generated_additional
-- question: In Renal cell trials for Atezolizumab using ICI+Anti-VEGF included in the meta-analysis, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_523 | csv_row_number: 523 | source_dataset: generated_additional
-- question: For Atezolizumab trials using ICI+MEKi, list the MEK inhibitor(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+MEKi';

-- item_id: gen_row_524 | csv_row_number: 524 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_525 | csv_row_number: 525 | source_dataset: generated_additional
-- question: In Small Cell Lung trials using ICI+Chemo included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_526 | csv_row_number: 526 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_527 | csv_row_number: 527 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_528 | csv_row_number: 528 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_529 | csv_row_number: 529 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_530 | csv_row_number: 530 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_531 | csv_row_number: 531 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_532 | csv_row_number: 532 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_533 | csv_row_number: 533 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_534 | csv_row_number: 534 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_535 | csv_row_number: 535 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_536 | csv_row_number: 536 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_537 | csv_row_number: 537 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_538 | csv_row_number: 538 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_539 | csv_row_number: 539 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Atezolizumab using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_540 | csv_row_number: 540 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_541 | csv_row_number: 541 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_542 | csv_row_number: 542 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials using monotherapy included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy';

-- item_id: gen_row_543 | csv_row_number: 543 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials using monotherapy included in the meta-analysis, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy';

-- item_id: gen_row_544 | csv_row_number: 544 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 using ICI+Chemo, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_545 | csv_row_number: 545 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_546 | csv_row_number: 546 | source_dataset: generated_additional
-- question: For Atezolizumab trials using ICI+Chemo included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_547 | csv_row_number: 547 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_548 | csv_row_number: 548 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_549 | csv_row_number: 549 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_550 | csv_row_number: 550 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_551 | csv_row_number: 551 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 using ICI plus BRAFi+MEKi included in the meta-analysis, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_552 | csv_row_number: 552 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 using ICI plus BRAFi+MEKi included in the meta-analysis, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_553 | csv_row_number: 553 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 for Atezolizumab using ICI+Anti-VEGF, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_554 | csv_row_number: 554 | source_dataset: generated_additional
-- question: In Colorectal trials using ICI+MEKi, list the MEK inhibitor(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Colorectal' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+MEKi';

-- item_id: gen_row_555 | csv_row_number: 555 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_556 | csv_row_number: 556 | source_dataset: generated_additional
-- question: For Atezolizumab trials using ICI+Chemo included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_557 | csv_row_number: 557 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_558 | csv_row_number: 558 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_559 | csv_row_number: 559 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_560 | csv_row_number: 560 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_561 | csv_row_number: 561 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_562 | csv_row_number: 562 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_563 | csv_row_number: 563 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_564 | csv_row_number: 564 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_565 | csv_row_number: 565 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_566 | csv_row_number: 566 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_567 | csv_row_number: 567 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_568 | csv_row_number: 568 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_569 | csv_row_number: 569 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_570 | csv_row_number: 570 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_571 | csv_row_number: 571 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_572 | csv_row_number: 572 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_573 | csv_row_number: 573 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_574 | csv_row_number: 574 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_575 | csv_row_number: 575 | source_dataset: generated_additional
-- question: In Small Cell Lung trials using ICI+Chemo included in the meta-analysis, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_576 | csv_row_number: 576 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_577 | csv_row_number: 577 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_578 | csv_row_number: 578 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_579 | csv_row_number: 579 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_580 | csv_row_number: 580 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_581 | csv_row_number: 581 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 using ICI+TKI included in the meta-analysis, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_582 | csv_row_number: 582 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Atezolizumab using ICI plus BRAFi+MEKi, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_583 | csv_row_number: 583 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Atezolizumab using ICI plus BRAFi+MEKi, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_584 | csv_row_number: 584 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 using ICI+Anti-VEGF included in the meta-analysis, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_585 | csv_row_number: 585 | source_dataset: generated_additional
-- question: In Phase 3 trials using ICI+MEKi, list the MEK inhibitor(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+MEKi';

-- item_id: gen_row_586 | csv_row_number: 586 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_587 | csv_row_number: 587 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 using combination therapy included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_588 | csv_row_number: 588 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_589 | csv_row_number: 589 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_590 | csv_row_number: 590 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_591 | csv_row_number: 591 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_592 | csv_row_number: 592 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_593 | csv_row_number: 593 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_594 | csv_row_number: 594 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_595 | csv_row_number: 595 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_596 | csv_row_number: 596 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_597 | csv_row_number: 597 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_598 | csv_row_number: 598 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_599 | csv_row_number: 599 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_600 | csv_row_number: 600 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_601 | csv_row_number: 601 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_602 | csv_row_number: 602 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_603 | csv_row_number: 603 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_604 | csv_row_number: 604 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 using monotherapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_605 | csv_row_number: 605 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 using monotherapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_606 | csv_row_number: 606 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 using ICI+Chemo, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_607 | csv_row_number: 607 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_608 | csv_row_number: 608 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_609 | csv_row_number: 609 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_610 | csv_row_number: 610 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_611 | csv_row_number: 611 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_612 | csv_row_number: 612 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_613 | csv_row_number: 613 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 using ICI plus BRAFi+MEKi included in the meta-analysis, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_614 | csv_row_number: 614 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 using ICI plus BRAFi+MEKi included in the meta-analysis, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_615 | csv_row_number: 615 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 using ICI+Anti-VEGF, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_616 | csv_row_number: 616 | source_dataset: generated_additional
-- question: In trials using ICI+MEKi, list the MEK inhibitor(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+MEKi';

-- item_id: gen_row_617 | csv_row_number: 617 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_618 | csv_row_number: 618 | source_dataset: generated_additional
-- question: For Ipilimumab trials using ICI+Chemo included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_619 | csv_row_number: 619 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_620 | csv_row_number: 620 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_621 | csv_row_number: 621 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_622 | csv_row_number: 622 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_623 | csv_row_number: 623 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_624 | csv_row_number: 624 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_625 | csv_row_number: 625 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_626 | csv_row_number: 626 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_627 | csv_row_number: 627 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_628 | csv_row_number: 628 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_629 | csv_row_number: 629 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_630 | csv_row_number: 630 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_631 | csv_row_number: 631 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_632 | csv_row_number: 632 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_633 | csv_row_number: 633 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_634 | csv_row_number: 634 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_635 | csv_row_number: 635 | source_dataset: generated_additional
-- question: In Melanoma trials using combination therapy included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination';

-- item_id: gen_row_636 | csv_row_number: 636 | source_dataset: generated_additional
-- question: In Melanoma trials using combination therapy included in the meta-analysis, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination';

-- item_id: gen_row_637 | csv_row_number: 637 | source_dataset: generated_additional
-- question: For Pembrolizumab trials using ICI+Chemo, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_638 | csv_row_number: 638 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_639 | csv_row_number: 639 | source_dataset: generated_additional
-- question: For Ipilimumab trials using ICI+Chemo included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_640 | csv_row_number: 640 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_641 | csv_row_number: 641 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_642 | csv_row_number: 642 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_643 | csv_row_number: 643 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_644 | csv_row_number: 644 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 using ICI plus BRAFi+MEKi, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_645 | csv_row_number: 645 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 using ICI plus BRAFi+MEKi, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_646 | csv_row_number: 646 | source_dataset: generated_additional
-- question: For Atezolizumab trials using ICI+Anti-VEGF included in the meta-analysis, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_647 | csv_row_number: 647 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_648 | csv_row_number: 648 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_649 | csv_row_number: 649 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_650 | csv_row_number: 650 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_651 | csv_row_number: 651 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_652 | csv_row_number: 652 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_653 | csv_row_number: 653 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_654 | csv_row_number: 654 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_655 | csv_row_number: 655 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_656 | csv_row_number: 656 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_657 | csv_row_number: 657 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_658 | csv_row_number: 658 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_659 | csv_row_number: 659 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_660 | csv_row_number: 660 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_661 | csv_row_number: 661 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_662 | csv_row_number: 662 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_663 | csv_row_number: 663 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_664 | csv_row_number: 664 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_665 | csv_row_number: 665 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 using combination therapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_666 | csv_row_number: 666 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 using combination therapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_667 | csv_row_number: 667 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 using ICI+Chemo, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_668 | csv_row_number: 668 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_669 | csv_row_number: 669 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_670 | csv_row_number: 670 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_671 | csv_row_number: 671 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_672 | csv_row_number: 672 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_673 | csv_row_number: 673 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_674 | csv_row_number: 674 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab using ICI plus BRAFi+MEKi, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_675 | csv_row_number: 675 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab using ICI plus BRAFi+MEKi, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_676 | csv_row_number: 676 | source_dataset: generated_additional
-- question: In Phase 3 trials using ICI+Anti-VEGF included in the meta-analysis, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_677 | csv_row_number: 677 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_678 | csv_row_number: 678 | source_dataset: generated_additional
-- question: For Pembrolizumab trials using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_679 | csv_row_number: 679 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_680 | csv_row_number: 680 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_681 | csv_row_number: 681 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_682 | csv_row_number: 682 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_683 | csv_row_number: 683 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_684 | csv_row_number: 684 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_685 | csv_row_number: 685 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_686 | csv_row_number: 686 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_687 | csv_row_number: 687 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_688 | csv_row_number: 688 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_689 | csv_row_number: 689 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_690 | csv_row_number: 690 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_691 | csv_row_number: 691 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_692 | csv_row_number: 692 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_693 | csv_row_number: 693 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Atezolizumab, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_694 | csv_row_number: 694 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Atezolizumab, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_695 | csv_row_number: 695 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 using monotherapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_696 | csv_row_number: 696 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 using monotherapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_697 | csv_row_number: 697 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 included in the meta-analysis, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_698 | csv_row_number: 698 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_699 | csv_row_number: 699 | source_dataset: generated_additional
-- question: For Pembrolizumab trials using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_700 | csv_row_number: 700 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_701 | csv_row_number: 701 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_702 | csv_row_number: 702 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Atezolizumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_703 | csv_row_number: 703 | source_dataset: generated_additional
-- question: In Renal cell trials for Avelumab using ICI+TKI included in the meta-analysis, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Avelumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_704 | csv_row_number: 704 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 using ICI plus BRAFi+MEKi, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_705 | csv_row_number: 705 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 using ICI plus BRAFi+MEKi, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_706 | csv_row_number: 706 | source_dataset: generated_additional
-- question: In Hepatocellular trials for Atezolizumab using ICI+Anti-VEGF, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Hepatocellular' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_707 | csv_row_number: 707 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_708 | csv_row_number: 708 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_709 | csv_row_number: 709 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_710 | csv_row_number: 710 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_711 | csv_row_number: 711 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_712 | csv_row_number: 712 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_713 | csv_row_number: 713 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_714 | csv_row_number: 714 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_715 | csv_row_number: 715 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_716 | csv_row_number: 716 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_717 | csv_row_number: 717 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_718 | csv_row_number: 718 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_719 | csv_row_number: 719 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_720 | csv_row_number: 720 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_721 | csv_row_number: 721 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_722 | csv_row_number: 722 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_723 | csv_row_number: 723 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_724 | csv_row_number: 724 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_725 | csv_row_number: 725 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_726 | csv_row_number: 726 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_727 | csv_row_number: 727 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab using ICI+Chemo, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_728 | csv_row_number: 728 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_729 | csv_row_number: 729 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_730 | csv_row_number: 730 | source_dataset: generated_additional
-- question: In Renal cell trials for Nivolumab, Ipilimumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab';

-- item_id: gen_row_731 | csv_row_number: 731 | source_dataset: generated_additional
-- question: In Melanoma trials for Pembrolizumab with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_732 | csv_row_number: 732 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_733 | csv_row_number: 733 | source_dataset: generated_additional
-- question: In Renal cell trials for Avelumab using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Avelumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_734 | csv_row_number: 734 | source_dataset: generated_additional
-- question: In Melanoma trials using ICI plus BRAFi+MEKi included in the meta-analysis, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_735 | csv_row_number: 735 | source_dataset: generated_additional
-- question: In Melanoma trials using ICI plus BRAFi+MEKi included in the meta-analysis, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_736 | csv_row_number: 736 | source_dataset: generated_additional
-- question: In Hepatocellular trials in Phase 3 using ICI+Anti-VEGF, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Hepatocellular' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_737 | csv_row_number: 737 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_738 | csv_row_number: 738 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab using combination therapy included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_739 | csv_row_number: 739 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_740 | csv_row_number: 740 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_741 | csv_row_number: 741 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_742 | csv_row_number: 742 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_743 | csv_row_number: 743 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_744 | csv_row_number: 744 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_745 | csv_row_number: 745 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_746 | csv_row_number: 746 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_747 | csv_row_number: 747 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_748 | csv_row_number: 748 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_749 | csv_row_number: 749 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_750 | csv_row_number: 750 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_751 | csv_row_number: 751 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_752 | csv_row_number: 752 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_753 | csv_row_number: 753 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_754 | csv_row_number: 754 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_755 | csv_row_number: 755 | source_dataset: generated_additional
-- question: In Phase 2 trials using combination therapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_756 | csv_row_number: 756 | source_dataset: generated_additional
-- question: In Phase 2 trials using combination therapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_757 | csv_row_number: 757 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_758 | csv_row_number: 758 | source_dataset: generated_additional
-- question: In Melanoma trials for Nivolumab with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_759 | csv_row_number: 759 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_760 | csv_row_number: 760 | source_dataset: generated_additional
-- question: In Small Cell Lung trials for Ipilimumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_761 | csv_row_number: 761 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_762 | csv_row_number: 762 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_763 | csv_row_number: 763 | source_dataset: generated_additional
-- question: In Renal cell trials for Pembrolizumab using ICI+TKI included in the meta-analysis, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_764 | csv_row_number: 764 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 using ICI plus BRAFi+MEKi, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_765 | csv_row_number: 765 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 using ICI plus BRAFi+MEKi, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_766 | csv_row_number: 766 | source_dataset: generated_additional
-- question: In Hepatocellular trials using ICI+Anti-VEGF included in the meta-analysis, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Hepatocellular' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_767 | csv_row_number: 767 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_768 | csv_row_number: 768 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_769 | csv_row_number: 769 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_770 | csv_row_number: 770 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_771 | csv_row_number: 771 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_772 | csv_row_number: 772 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_773 | csv_row_number: 773 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_774 | csv_row_number: 774 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_775 | csv_row_number: 775 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_776 | csv_row_number: 776 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_777 | csv_row_number: 777 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_778 | csv_row_number: 778 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_779 | csv_row_number: 779 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_780 | csv_row_number: 780 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_781 | csv_row_number: 781 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_782 | csv_row_number: 782 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_783 | csv_row_number: 783 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_784 | csv_row_number: 784 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_785 | csv_row_number: 785 | source_dataset: generated_additional
-- question: In Phase 3 trials using monotherapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_786 | csv_row_number: 786 | source_dataset: generated_additional
-- question: In Phase 3 trials using monotherapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_787 | csv_row_number: 787 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 using ICI+Chemo, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_788 | csv_row_number: 788 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_789 | csv_row_number: 789 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_790 | csv_row_number: 790 | source_dataset: generated_additional
-- question: In Bladder trials for Pembrolizumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_791 | csv_row_number: 791 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_792 | csv_row_number: 792 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_793 | csv_row_number: 793 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 for Nivolumab using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_794 | csv_row_number: 794 | source_dataset: generated_additional
-- question: For Atezolizumab trials using ICI plus BRAFi+MEKi included in the meta-analysis, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_795 | csv_row_number: 795 | source_dataset: generated_additional
-- question: For Atezolizumab trials using ICI plus BRAFi+MEKi included in the meta-analysis, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_796 | csv_row_number: 796 | source_dataset: generated_additional
-- question: In Renal cell trials for Atezolizumab using ICI+Anti-VEGF, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_797 | csv_row_number: 797 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_798 | csv_row_number: 798 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_799 | csv_row_number: 799 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_800 | csv_row_number: 800 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_801 | csv_row_number: 801 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_802 | csv_row_number: 802 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_803 | csv_row_number: 803 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_804 | csv_row_number: 804 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_805 | csv_row_number: 805 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_806 | csv_row_number: 806 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_807 | csv_row_number: 807 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_808 | csv_row_number: 808 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_809 | csv_row_number: 809 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_810 | csv_row_number: 810 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_811 | csv_row_number: 811 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_812 | csv_row_number: 812 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_813 | csv_row_number: 813 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_814 | csv_row_number: 814 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_815 | csv_row_number: 815 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_816 | csv_row_number: 816 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_817 | csv_row_number: 817 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_818 | csv_row_number: 818 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Atezolizumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_819 | csv_row_number: 819 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_820 | csv_row_number: 820 | source_dataset: generated_additional
-- question: In Breast trials for Pembrolizumab, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_821 | csv_row_number: 821 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_822 | csv_row_number: 822 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_823 | csv_row_number: 823 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_824 | csv_row_number: 824 | source_dataset: generated_additional
-- question: For Pembrolizumab trials using ICI plus BRAFi+MEKi included in the meta-analysis, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_825 | csv_row_number: 825 | source_dataset: generated_additional
-- question: For Pembrolizumab trials using ICI plus BRAFi+MEKi included in the meta-analysis, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_826 | csv_row_number: 826 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 using ICI+Anti-VEGF, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_827 | csv_row_number: 827 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_828 | csv_row_number: 828 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 using combination therapy included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_829 | csv_row_number: 829 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_830 | csv_row_number: 830 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_831 | csv_row_number: 831 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_832 | csv_row_number: 832 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_833 | csv_row_number: 833 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_834 | csv_row_number: 834 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_835 | csv_row_number: 835 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_836 | csv_row_number: 836 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_837 | csv_row_number: 837 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_838 | csv_row_number: 838 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_839 | csv_row_number: 839 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_840 | csv_row_number: 840 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_841 | csv_row_number: 841 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_842 | csv_row_number: 842 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_843 | csv_row_number: 843 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_844 | csv_row_number: 844 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_845 | csv_row_number: 845 | source_dataset: generated_additional
-- question: In Small Cell Lung trials using combination therapy included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination';

-- item_id: gen_row_846 | csv_row_number: 846 | source_dataset: generated_additional
-- question: In Small Cell Lung trials using combination therapy included in the meta-analysis, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination';

-- item_id: gen_row_847 | csv_row_number: 847 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_848 | csv_row_number: 848 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_849 | csv_row_number: 849 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_850 | csv_row_number: 850 | source_dataset: generated_additional
-- question: In Colorectal trials for Atezolizumab, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Colorectal' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_851 | csv_row_number: 851 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Atezolizumab with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_852 | csv_row_number: 852 | source_dataset: generated_additional
-- question: In Small Cell Lung trials for Ipilimumab with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_853 | csv_row_number: 853 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_854 | csv_row_number: 854 | source_dataset: generated_additional
-- question: In Melanoma trials for Atezolizumab using ICI plus BRAFi+MEKi, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_855 | csv_row_number: 855 | source_dataset: generated_additional
-- question: In Melanoma trials for Atezolizumab using ICI plus BRAFi+MEKi, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_856 | csv_row_number: 856 | source_dataset: generated_additional
-- question: In Renal cell trials using ICI+Anti-VEGF included in the meta-analysis, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_857 | csv_row_number: 857 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_858 | csv_row_number: 858 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Atezolizumab using combination therapy, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_859 | csv_row_number: 859 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_860 | csv_row_number: 860 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_861 | csv_row_number: 861 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_862 | csv_row_number: 862 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_863 | csv_row_number: 863 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_864 | csv_row_number: 864 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_865 | csv_row_number: 865 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_866 | csv_row_number: 866 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_867 | csv_row_number: 867 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_868 | csv_row_number: 868 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_869 | csv_row_number: 869 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_870 | csv_row_number: 870 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_871 | csv_row_number: 871 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_872 | csv_row_number: 872 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_873 | csv_row_number: 873 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_874 | csv_row_number: 874 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_875 | csv_row_number: 875 | source_dataset: generated_additional
-- question: In Breast trials in Phase 2 using combination therapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_876 | csv_row_number: 876 | source_dataset: generated_additional
-- question: In Breast trials in Phase 2 using combination therapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_877 | csv_row_number: 877 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_878 | csv_row_number: 878 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_879 | csv_row_number: 879 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_880 | csv_row_number: 880 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials for Nivolumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_881 | csv_row_number: 881 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_882 | csv_row_number: 882 | source_dataset: generated_additional
-- question: In Breast trials for Pembrolizumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_883 | csv_row_number: 883 | source_dataset: generated_additional
-- question: In Renal cell trials for Pembrolizumab using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_884 | csv_row_number: 884 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 using ICI plus BRAFi+MEKi, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_885 | csv_row_number: 885 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 using ICI plus BRAFi+MEKi, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_886 | csv_row_number: 886 | source_dataset: generated_additional
-- question: For Atezolizumab trials using ICI+Anti-VEGF, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_887 | csv_row_number: 887 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_888 | csv_row_number: 888 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 using combination therapy included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_889 | csv_row_number: 889 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_890 | csv_row_number: 890 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_891 | csv_row_number: 891 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_892 | csv_row_number: 892 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_893 | csv_row_number: 893 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_894 | csv_row_number: 894 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_895 | csv_row_number: 895 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_896 | csv_row_number: 896 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_897 | csv_row_number: 897 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_898 | csv_row_number: 898 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_899 | csv_row_number: 899 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_900 | csv_row_number: 900 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_901 | csv_row_number: 901 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_902 | csv_row_number: 902 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_903 | csv_row_number: 903 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_904 | csv_row_number: 904 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Nivolumab, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_905 | csv_row_number: 905 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_906 | csv_row_number: 906 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_907 | csv_row_number: 907 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_908 | csv_row_number: 908 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_909 | csv_row_number: 909 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_910 | csv_row_number: 910 | source_dataset: generated_additional
-- question: In Multiple Myeloma trials for Pembrolizumab, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Multiple Myeloma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_911 | csv_row_number: 911 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_912 | csv_row_number: 912 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Pembrolizumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_913 | csv_row_number: 913 | source_dataset: generated_additional
-- question: In Phase 3 trials using ICI+TKI included in the meta-analysis, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_914 | csv_row_number: 914 | source_dataset: generated_additional
-- question: In Phase 2 trials using ICI plus BRAFi+MEKi included in the meta-analysis, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_915 | csv_row_number: 915 | source_dataset: generated_additional
-- question: In Phase 2 trials using ICI plus BRAFi+MEKi included in the meta-analysis, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_916 | csv_row_number: 916 | source_dataset: generated_additional
-- question: In Phase 3 trials using ICI+Anti-VEGF, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_917 | csv_row_number: 917 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_918 | csv_row_number: 918 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 using combination therapy included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_919 | csv_row_number: 919 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_920 | csv_row_number: 920 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_921 | csv_row_number: 921 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_922 | csv_row_number: 922 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_923 | csv_row_number: 923 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_924 | csv_row_number: 924 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_925 | csv_row_number: 925 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_926 | csv_row_number: 926 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_927 | csv_row_number: 927 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_928 | csv_row_number: 928 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_929 | csv_row_number: 929 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_930 | csv_row_number: 930 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_931 | csv_row_number: 931 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_932 | csv_row_number: 932 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Pembrolizumab using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_933 | csv_row_number: 933 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_934 | csv_row_number: 934 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_935 | csv_row_number: 935 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_936 | csv_row_number: 936 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_937 | csv_row_number: 937 | source_dataset: generated_additional
-- question: In Breast trials for Pembrolizumab using ICI+Chemo, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_938 | csv_row_number: 938 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_939 | csv_row_number: 939 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_940 | csv_row_number: 940 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_941 | csv_row_number: 941 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_942 | csv_row_number: 942 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_943 | csv_row_number: 943 | source_dataset: generated_additional
-- question: In Phase 3 trials using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_944 | csv_row_number: 944 | source_dataset: generated_additional
-- question: In Phase 3 trials using ICI plus BRAFi+MEKi included in the meta-analysis, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_945 | csv_row_number: 945 | source_dataset: generated_additional
-- question: In Phase 3 trials using ICI plus BRAFi+MEKi included in the meta-analysis, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_946 | csv_row_number: 946 | source_dataset: generated_additional
-- question: In trials using ICI+Anti-VEGF included in the meta-analysis, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_947 | csv_row_number: 947 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_948 | csv_row_number: 948 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_949 | csv_row_number: 949 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_950 | csv_row_number: 950 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_951 | csv_row_number: 951 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_952 | csv_row_number: 952 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_953 | csv_row_number: 953 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_954 | csv_row_number: 954 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_955 | csv_row_number: 955 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_956 | csv_row_number: 956 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_957 | csv_row_number: 957 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_958 | csv_row_number: 958 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_959 | csv_row_number: 959 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_960 | csv_row_number: 960 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_961 | csv_row_number: 961 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_962 | csv_row_number: 962 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, Ipilimumab using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_963 | csv_row_number: 963 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_964 | csv_row_number: 964 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Pembrolizumab, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_965 | csv_row_number: 965 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 using combination therapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_966 | csv_row_number: 966 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 using combination therapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_967 | csv_row_number: 967 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_968 | csv_row_number: 968 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_969 | csv_row_number: 969 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_970 | csv_row_number: 970 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab, Tremelimumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab';

-- item_id: gen_row_971 | csv_row_number: 971 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_972 | csv_row_number: 972 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Ipilimumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_973 | csv_row_number: 973 | source_dataset: generated_additional
-- question: In Renal cell trials using ICI+TKI included in the meta-analysis, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_974 | csv_row_number: 974 | source_dataset: generated_additional
-- question: For Pembrolizumab trials using ICI plus BRAFi+MEKi, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_975 | csv_row_number: 975 | source_dataset: generated_additional
-- question: For Pembrolizumab trials using ICI plus BRAFi+MEKi, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_976 | csv_row_number: 976 | source_dataset: generated_additional
-- question: In Hepatocellular trials using ICI+Anti-VEGF, list the anti-VEGF agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Hepatocellular' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Anti-VEGF';

-- item_id: gen_row_977 | csv_row_number: 977 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_978 | csv_row_number: 978 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 using combination therapy included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_979 | csv_row_number: 979 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_980 | csv_row_number: 980 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_981 | csv_row_number: 981 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_982 | csv_row_number: 982 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_983 | csv_row_number: 983 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_984 | csv_row_number: 984 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_985 | csv_row_number: 985 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_986 | csv_row_number: 986 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_987 | csv_row_number: 987 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_988 | csv_row_number: 988 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_989 | csv_row_number: 989 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_990 | csv_row_number: 990 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_991 | csv_row_number: 991 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_992 | csv_row_number: 992 | source_dataset: generated_additional
-- question: In Renal cell trials for Nivolumab, Ipilimumab using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab';

-- item_id: gen_row_993 | csv_row_number: 993 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_994 | csv_row_number: 994 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_995 | csv_row_number: 995 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 using combination therapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_996 | csv_row_number: 996 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 using combination therapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_997 | csv_row_number: 997 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_998 | csv_row_number: 998 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_999 | csv_row_number: 999 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1000 | csv_row_number: 1000 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1001 | csv_row_number: 1001 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, Ipilimumab with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1002 | csv_row_number: 1002 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 2 for Ipilimumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1003 | csv_row_number: 1003 | source_dataset: generated_additional
-- question: For Avelumab trials using ICI+TKI included in the meta-analysis, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Avelumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1004 | csv_row_number: 1004 | source_dataset: generated_additional
-- question: In Phase 2 trials using ICI plus BRAFi+MEKi, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_1005 | csv_row_number: 1005 | source_dataset: generated_additional
-- question: In Phase 2 trials using ICI plus BRAFi+MEKi, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_1006 | csv_row_number: 1006 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1007 | csv_row_number: 1007 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 using combination therapy included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1008 | csv_row_number: 1008 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1009 | csv_row_number: 1009 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1010 | csv_row_number: 1010 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1011 | csv_row_number: 1011 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1012 | csv_row_number: 1012 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1013 | csv_row_number: 1013 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1014 | csv_row_number: 1014 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1015 | csv_row_number: 1015 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1016 | csv_row_number: 1016 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1017 | csv_row_number: 1017 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1018 | csv_row_number: 1018 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1019 | csv_row_number: 1019 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1020 | csv_row_number: 1020 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1021 | csv_row_number: 1021 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 for Nivolumab, Ipilimumab using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1022 | csv_row_number: 1022 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1023 | csv_row_number: 1023 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1024 | csv_row_number: 1024 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1025 | csv_row_number: 1025 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1026 | csv_row_number: 1026 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1027 | csv_row_number: 1027 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1028 | csv_row_number: 1028 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1029 | csv_row_number: 1029 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab, Ipilimumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab';

-- item_id: gen_row_1030 | csv_row_number: 1030 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1031 | csv_row_number: 1031 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 2 with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1032 | csv_row_number: 1032 | source_dataset: generated_additional
-- question: For Avelumab trials using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Avelumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1033 | csv_row_number: 1033 | source_dataset: generated_additional
-- question: In trials using ICI plus BRAFi+MEKi included in the meta-analysis, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_1034 | csv_row_number: 1034 | source_dataset: generated_additional
-- question: In trials using ICI plus BRAFi+MEKi included in the meta-analysis, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_1035 | csv_row_number: 1035 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1036 | csv_row_number: 1036 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 using combination therapy included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1037 | csv_row_number: 1037 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1038 | csv_row_number: 1038 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1039 | csv_row_number: 1039 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1040 | csv_row_number: 1040 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1041 | csv_row_number: 1041 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1042 | csv_row_number: 1042 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1043 | csv_row_number: 1043 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1044 | csv_row_number: 1044 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1045 | csv_row_number: 1045 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1046 | csv_row_number: 1046 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1047 | csv_row_number: 1047 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1048 | csv_row_number: 1048 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1049 | csv_row_number: 1049 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1050 | csv_row_number: 1050 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 for Pembrolizumab using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1051 | csv_row_number: 1051 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1052 | csv_row_number: 1052 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1053 | csv_row_number: 1053 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1054 | csv_row_number: 1054 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1055 | csv_row_number: 1055 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 using ICI+Chemo, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1056 | csv_row_number: 1056 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1057 | csv_row_number: 1057 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1058 | csv_row_number: 1058 | source_dataset: generated_additional
-- question: In Prostate trials for Ipilimumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Prostate' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1059 | csv_row_number: 1059 | source_dataset: generated_additional
-- question: In Small Cell Lung trials for Ipilimumab with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1060 | csv_row_number: 1060 | source_dataset: generated_additional
-- question: In Urothelial trials for Atezolizumab with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Urothelial' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_1061 | csv_row_number: 1061 | source_dataset: generated_additional
-- question: For Durvalumab trials using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1062 | csv_row_number: 1062 | source_dataset: generated_additional
-- question: For Atezolizumab trials using ICI plus BRAFi+MEKi, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_1063 | csv_row_number: 1063 | source_dataset: generated_additional
-- question: For Atezolizumab trials using ICI plus BRAFi+MEKi, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_1064 | csv_row_number: 1064 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1065 | csv_row_number: 1065 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 using combination therapy, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1066 | csv_row_number: 1066 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1067 | csv_row_number: 1067 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1068 | csv_row_number: 1068 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1069 | csv_row_number: 1069 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1070 | csv_row_number: 1070 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1071 | csv_row_number: 1071 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1072 | csv_row_number: 1072 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1073 | csv_row_number: 1073 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1074 | csv_row_number: 1074 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1075 | csv_row_number: 1075 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1076 | csv_row_number: 1076 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1077 | csv_row_number: 1077 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1078 | csv_row_number: 1078 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1079 | csv_row_number: 1079 | source_dataset: generated_additional
-- question: In Small Cell Lung trials for Ipilimumab using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1080 | csv_row_number: 1080 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1081 | csv_row_number: 1081 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1082 | csv_row_number: 1082 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1083 | csv_row_number: 1083 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1084 | csv_row_number: 1084 | source_dataset: generated_additional
-- question: In Phase 2 trials using ICI+Chemo included in the meta-analysis, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1085 | csv_row_number: 1085 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1086 | csv_row_number: 1086 | source_dataset: generated_additional
-- question: In Breast trials for Pembrolizumab using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1087 | csv_row_number: 1087 | source_dataset: generated_additional
-- question: In Renal cell trials for Atezolizumab, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_1088 | csv_row_number: 1088 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1089 | csv_row_number: 1089 | source_dataset: generated_additional
-- question: In Urothelial trials in Phase 3 for Atezolizumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Urothelial' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1090 | csv_row_number: 1090 | source_dataset: generated_additional
-- question: For Nivolumab trials in Phase 3 using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1091 | csv_row_number: 1091 | source_dataset: generated_additional
-- question: In Phase 3 trials using ICI plus BRAFi+MEKi, identify the BRAF inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_1092 | csv_row_number: 1092 | source_dataset: generated_additional
-- question: In Phase 3 trials using ICI plus BRAFi+MEKi, identify the MEK inhibitor used in the regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_1093 | csv_row_number: 1093 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1094 | csv_row_number: 1094 | source_dataset: generated_additional
-- question: In Breast trials for Pembrolizumab using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1095 | csv_row_number: 1095 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1096 | csv_row_number: 1096 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1097 | csv_row_number: 1097 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1098 | csv_row_number: 1098 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1099 | csv_row_number: 1099 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1100 | csv_row_number: 1100 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1101 | csv_row_number: 1101 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1102 | csv_row_number: 1102 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1103 | csv_row_number: 1103 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1104 | csv_row_number: 1104 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1105 | csv_row_number: 1105 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1106 | csv_row_number: 1106 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1107 | csv_row_number: 1107 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1108 | csv_row_number: 1108 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1109 | csv_row_number: 1109 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1110 | csv_row_number: 1110 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1111 | csv_row_number: 1111 | source_dataset: generated_additional
-- question: In Urothelial trials in Phase 3 using monotherapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Urothelial' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1112 | csv_row_number: 1112 | source_dataset: generated_additional
-- question: In Urothelial trials in Phase 3 using monotherapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Urothelial' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1113 | csv_row_number: 1113 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1114 | csv_row_number: 1114 | source_dataset: generated_additional
-- question: In Small Cell Lung trials for Ipilimumab with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1115 | csv_row_number: 1115 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1116 | csv_row_number: 1116 | source_dataset: generated_additional
-- question: In Renal cell trials for Nivolumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1117 | csv_row_number: 1117 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1118 | csv_row_number: 1118 | source_dataset: generated_additional
-- question: In Urothelial trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Urothelial' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1119 | csv_row_number: 1119 | source_dataset: generated_additional
-- question: For Pembrolizumab trials using ICI+TKI included in the meta-analysis, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1120 | csv_row_number: 1120 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Atezolizumab, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1121 | csv_row_number: 1121 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1122 | csv_row_number: 1122 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1123 | csv_row_number: 1123 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1124 | csv_row_number: 1124 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1125 | csv_row_number: 1125 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1126 | csv_row_number: 1126 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1127 | csv_row_number: 1127 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1128 | csv_row_number: 1128 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1129 | csv_row_number: 1129 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Atezolizumab, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1130 | csv_row_number: 1130 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1131 | csv_row_number: 1131 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1132 | csv_row_number: 1132 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1133 | csv_row_number: 1133 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1134 | csv_row_number: 1134 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1135 | csv_row_number: 1135 | source_dataset: generated_additional
-- question: In Breast trials for Pembrolizumab using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1136 | csv_row_number: 1136 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1137 | csv_row_number: 1137 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1138 | csv_row_number: 1138 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1139 | csv_row_number: 1139 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1140 | csv_row_number: 1140 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 using ICI+Chemo, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1141 | csv_row_number: 1141 | source_dataset: generated_additional
-- question: For Durvalumab trials in Phase 3 with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1142 | csv_row_number: 1142 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1143 | csv_row_number: 1143 | source_dataset: generated_additional
-- question: In Small Cell Lung trials for Atezolizumab, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_1144 | csv_row_number: 1144 | source_dataset: generated_additional
-- question: For Nivolumab, Ipilimumab trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1145 | csv_row_number: 1145 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1146 | csv_row_number: 1146 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1147 | csv_row_number: 1147 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1148 | csv_row_number: 1148 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab using combination therapy included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1149 | csv_row_number: 1149 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1150 | csv_row_number: 1150 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1151 | csv_row_number: 1151 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1152 | csv_row_number: 1152 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1153 | csv_row_number: 1153 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1154 | csv_row_number: 1154 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1155 | csv_row_number: 1155 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1156 | csv_row_number: 1156 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Durvalumab, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1157 | csv_row_number: 1157 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1158 | csv_row_number: 1158 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1159 | csv_row_number: 1159 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1160 | csv_row_number: 1160 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1161 | csv_row_number: 1161 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1162 | csv_row_number: 1162 | source_dataset: generated_additional
-- question: In Breast trials in Phase 2 for Pembrolizumab using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1163 | csv_row_number: 1163 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1164 | csv_row_number: 1164 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1165 | csv_row_number: 1165 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 using monotherapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1166 | csv_row_number: 1166 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 using monotherapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1167 | csv_row_number: 1167 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 using ICI+TKI, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1168 | csv_row_number: 1168 | source_dataset: generated_additional
-- question: For Durvalumab, Tremelimumab trials in Phase 3 with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1169 | csv_row_number: 1169 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1170 | csv_row_number: 1170 | source_dataset: generated_additional
-- question: In Urothelial trials for Atezolizumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Urothelial' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_1171 | csv_row_number: 1171 | source_dataset: generated_additional
-- question: In Breast trials for Pembrolizumab with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1172 | csv_row_number: 1172 | source_dataset: generated_additional
-- question: In Colorectal trials in Phase 3 for Pembrolizumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Colorectal' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1173 | csv_row_number: 1173 | source_dataset: generated_additional
-- question: In Renal cell trials for Nivolumab using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1174 | csv_row_number: 1174 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1175 | csv_row_number: 1175 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1176 | csv_row_number: 1176 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1177 | csv_row_number: 1177 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1178 | csv_row_number: 1178 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1179 | csv_row_number: 1179 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1180 | csv_row_number: 1180 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1181 | csv_row_number: 1181 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1182 | csv_row_number: 1182 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1183 | csv_row_number: 1183 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1184 | csv_row_number: 1184 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1185 | csv_row_number: 1185 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1186 | csv_row_number: 1186 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1187 | csv_row_number: 1187 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1188 | csv_row_number: 1188 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1189 | csv_row_number: 1189 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Pembrolizumab using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1190 | csv_row_number: 1190 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1191 | csv_row_number: 1191 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1192 | csv_row_number: 1192 | source_dataset: generated_additional
-- question: In Bladder trials using monotherapy included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy';

-- item_id: gen_row_1193 | csv_row_number: 1193 | source_dataset: generated_additional
-- question: In Bladder trials using monotherapy included in the meta-analysis, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy';

-- item_id: gen_row_1194 | csv_row_number: 1194 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1195 | csv_row_number: 1195 | source_dataset: generated_additional
-- question: In Bladder trials for Pembrolizumab with chemotherapy control included in the meta-analysis, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1196 | csv_row_number: 1196 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1197 | csv_row_number: 1197 | source_dataset: generated_additional
-- question: In Bladder trials for Atezolizumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_1198 | csv_row_number: 1198 | source_dataset: generated_additional
-- question: In Breast trials in Phase 2 for Durvalumab with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1199 | csv_row_number: 1199 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Avelumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Avelumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1200 | csv_row_number: 1200 | source_dataset: generated_additional
-- question: In Renal cell trials using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1201 | csv_row_number: 1201 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1202 | csv_row_number: 1202 | source_dataset: generated_additional
-- question: In Phase 2 trials using ICI+Chemo included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1203 | csv_row_number: 1203 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1204 | csv_row_number: 1204 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1205 | csv_row_number: 1205 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1206 | csv_row_number: 1206 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1207 | csv_row_number: 1207 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1208 | csv_row_number: 1208 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1209 | csv_row_number: 1209 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1210 | csv_row_number: 1210 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1211 | csv_row_number: 1211 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1212 | csv_row_number: 1212 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1213 | csv_row_number: 1213 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1214 | csv_row_number: 1214 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1215 | csv_row_number: 1215 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1216 | csv_row_number: 1216 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1217 | csv_row_number: 1217 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1218 | csv_row_number: 1218 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1219 | csv_row_number: 1219 | source_dataset: generated_additional
-- question: In Breast trials using combination therapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination';

-- item_id: gen_row_1220 | csv_row_number: 1220 | source_dataset: generated_additional
-- question: In Breast trials using combination therapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination';

-- item_id: gen_row_1221 | csv_row_number: 1221 | source_dataset: generated_additional
-- question: In Breast trials in Phase 2 using ICI+Chemo, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1222 | csv_row_number: 1222 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 for Pembrolizumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1223 | csv_row_number: 1223 | source_dataset: generated_additional
-- question: In Phase 2 trials using ICI+Chemo included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1224 | csv_row_number: 1224 | source_dataset: generated_additional
-- question: In Breast trials for Atezolizumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_1225 | csv_row_number: 1225 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Pembrolizumab with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1226 | csv_row_number: 1226 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1227 | csv_row_number: 1227 | source_dataset: generated_additional
-- question: For Pembrolizumab trials using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1228 | csv_row_number: 1228 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1229 | csv_row_number: 1229 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 3 using combination therapy, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1230 | csv_row_number: 1230 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1231 | csv_row_number: 1231 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1232 | csv_row_number: 1232 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1233 | csv_row_number: 1233 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1234 | csv_row_number: 1234 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1235 | csv_row_number: 1235 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1236 | csv_row_number: 1236 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1237 | csv_row_number: 1237 | source_dataset: generated_additional
-- question: For Atezolizumab trials in Phase 2, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1238 | csv_row_number: 1238 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1239 | csv_row_number: 1239 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1240 | csv_row_number: 1240 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1241 | csv_row_number: 1241 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1242 | csv_row_number: 1242 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1243 | csv_row_number: 1243 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Avelumab using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Avelumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1244 | csv_row_number: 1244 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1245 | csv_row_number: 1245 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1246 | csv_row_number: 1246 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 using combination therapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1247 | csv_row_number: 1247 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 using combination therapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1248 | csv_row_number: 1248 | source_dataset: generated_additional
-- question: In Breast trials using ICI+Chemo, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1249 | csv_row_number: 1249 | source_dataset: generated_additional
-- question: In Breast trials for Pembrolizumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1250 | csv_row_number: 1250 | source_dataset: generated_additional
-- question: For Atezolizumab trials using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1251 | csv_row_number: 1251 | source_dataset: generated_additional
-- question: In Breast trials for Atezolizumab, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_1252 | csv_row_number: 1252 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1253 | csv_row_number: 1253 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Ipilimumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1254 | csv_row_number: 1254 | source_dataset: generated_additional
-- question: In trials using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1255 | csv_row_number: 1255 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1256 | csv_row_number: 1256 | source_dataset: generated_additional
-- question: For Atezolizumab trials using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1257 | csv_row_number: 1257 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1258 | csv_row_number: 1258 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1259 | csv_row_number: 1259 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1260 | csv_row_number: 1260 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1261 | csv_row_number: 1261 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1262 | csv_row_number: 1262 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1263 | csv_row_number: 1263 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1264 | csv_row_number: 1264 | source_dataset: generated_additional
-- question: In Bladder trials in Phase 3 included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1265 | csv_row_number: 1265 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1266 | csv_row_number: 1266 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1267 | csv_row_number: 1267 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1268 | csv_row_number: 1268 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1269 | csv_row_number: 1269 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1270 | csv_row_number: 1270 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1271 | csv_row_number: 1271 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_1272 | csv_row_number: 1272 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_1273 | csv_row_number: 1273 | source_dataset: generated_additional
-- question: In Melanoma trials using monotherapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy';

-- item_id: gen_row_1274 | csv_row_number: 1274 | source_dataset: generated_additional
-- question: In Melanoma trials using monotherapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy';

-- item_id: gen_row_1275 | csv_row_number: 1275 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1276 | csv_row_number: 1276 | source_dataset: generated_additional
-- question: In Breast trials in Phase 2 for Durvalumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1277 | csv_row_number: 1277 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1278 | csv_row_number: 1278 | source_dataset: generated_additional
-- question: In Breast trials for Durvalumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1279 | csv_row_number: 1279 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab, Ipilimumab with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab';

-- item_id: gen_row_1280 | csv_row_number: 1280 | source_dataset: generated_additional
-- question: In Pancreatic trials for Ipilimumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Pancreatic' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1281 | csv_row_number: 1281 | source_dataset: generated_additional
-- question: In trials using ICI+TKI included in the meta-analysis, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1282 | csv_row_number: 1282 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1283 | csv_row_number: 1283 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3 using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1284 | csv_row_number: 1284 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1285 | csv_row_number: 1285 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1286 | csv_row_number: 1286 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1287 | csv_row_number: 1287 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1288 | csv_row_number: 1288 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1289 | csv_row_number: 1289 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1290 | csv_row_number: 1290 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1291 | csv_row_number: 1291 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1292 | csv_row_number: 1292 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1293 | csv_row_number: 1293 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1294 | csv_row_number: 1294 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1295 | csv_row_number: 1295 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1296 | csv_row_number: 1296 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1297 | csv_row_number: 1297 | source_dataset: generated_additional
-- question: In Melanoma trials for Ipilimumab using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1298 | csv_row_number: 1298 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1299 | csv_row_number: 1299 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1300 | csv_row_number: 1300 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials using monotherapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy';

-- item_id: gen_row_1301 | csv_row_number: 1301 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials using monotherapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy';

-- item_id: gen_row_1302 | csv_row_number: 1302 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1303 | csv_row_number: 1303 | source_dataset: generated_additional
-- question: In Breast trials in Phase 2 for Pembrolizumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1304 | csv_row_number: 1304 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1305 | csv_row_number: 1305 | source_dataset: generated_additional
-- question: In Colorectal trials for Durvalumab, Tremelimumab, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Colorectal' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab';

-- item_id: gen_row_1306 | csv_row_number: 1306 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Ipilimumab with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1307 | csv_row_number: 1307 | source_dataset: generated_additional
-- question: In Pancreatic trials in Phase 2 for Ipilimumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Pancreatic' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1308 | csv_row_number: 1308 | source_dataset: generated_additional
-- question: For Nivolumab trials using ICI+TKI, list the TKI agent(s) mentioned in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1309 | csv_row_number: 1309 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1310 | csv_row_number: 1310 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1311 | csv_row_number: 1311 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1312 | csv_row_number: 1312 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1313 | csv_row_number: 1313 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1314 | csv_row_number: 1314 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1315 | csv_row_number: 1315 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1316 | csv_row_number: 1316 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1317 | csv_row_number: 1317 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1318 | csv_row_number: 1318 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1319 | csv_row_number: 1319 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1320 | csv_row_number: 1320 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1321 | csv_row_number: 1321 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1322 | csv_row_number: 1322 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1323 | csv_row_number: 1323 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1324 | csv_row_number: 1324 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 for Pembrolizumab using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1325 | csv_row_number: 1325 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, Ipilimumab, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1326 | csv_row_number: 1326 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, Ipilimumab, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1327 | csv_row_number: 1327 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 using combination therapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1328 | csv_row_number: 1328 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 using combination therapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1329 | csv_row_number: 1329 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1330 | csv_row_number: 1330 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Pembrolizumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1331 | csv_row_number: 1331 | source_dataset: generated_additional
-- question: In Breast trials using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1332 | csv_row_number: 1332 | source_dataset: generated_additional
-- question: In Esophageal/GEJ trials for Nivolumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Esophageal/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1333 | csv_row_number: 1333 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 2 for Ipilimumab with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1334 | csv_row_number: 1334 | source_dataset: generated_additional
-- question: In Pancreatic trials in Phase 2 with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Pancreatic' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1335 | csv_row_number: 1335 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1336 | csv_row_number: 1336 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 3 using ICI+TKI, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1337 | csv_row_number: 1337 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1338 | csv_row_number: 1338 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1339 | csv_row_number: 1339 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1340 | csv_row_number: 1340 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1341 | csv_row_number: 1341 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1342 | csv_row_number: 1342 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1343 | csv_row_number: 1343 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1344 | csv_row_number: 1344 | source_dataset: generated_additional
-- question: In Head and Neck trials for Nivolumab included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab';

-- item_id: gen_row_1345 | csv_row_number: 1345 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1346 | csv_row_number: 1346 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1347 | csv_row_number: 1347 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1348 | csv_row_number: 1348 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1349 | csv_row_number: 1349 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1350 | csv_row_number: 1350 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 2 using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1351 | csv_row_number: 1351 | source_dataset: generated_additional
-- question: In Renal cell trials for Nivolumab, Ipilimumab included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab';

-- item_id: gen_row_1352 | csv_row_number: 1352 | source_dataset: generated_additional
-- question: In Renal cell trials for Nivolumab, Ipilimumab included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab';

-- item_id: gen_row_1353 | csv_row_number: 1353 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1354 | csv_row_number: 1354 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1355 | csv_row_number: 1355 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1356 | csv_row_number: 1356 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1357 | csv_row_number: 1357 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials in Phase 3 for Pembrolizumab, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1358 | csv_row_number: 1358 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials for Avelumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Avelumab';

-- item_id: gen_row_1359 | csv_row_number: 1359 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 2 with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1360 | csv_row_number: 1360 | source_dataset: generated_additional
-- question: In Urothelial trials in Phase 3 for Durvalumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Urothelial' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1361 | csv_row_number: 1361 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1362 | csv_row_number: 1362 | source_dataset: generated_additional
-- question: In Breast trials for Atezolizumab using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1363 | csv_row_number: 1363 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1364 | csv_row_number: 1364 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1365 | csv_row_number: 1365 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1366 | csv_row_number: 1366 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1367 | csv_row_number: 1367 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1368 | csv_row_number: 1368 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1369 | csv_row_number: 1369 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1370 | csv_row_number: 1370 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1371 | csv_row_number: 1371 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1372 | csv_row_number: 1372 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1373 | csv_row_number: 1373 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1374 | csv_row_number: 1374 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1375 | csv_row_number: 1375 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1376 | csv_row_number: 1376 | source_dataset: generated_additional
-- question: In Multiple Myeloma trials for Pembrolizumab using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Multiple Myeloma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1377 | csv_row_number: 1377 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 for Nivolumab, Ipilimumab, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1378 | csv_row_number: 1378 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 for Nivolumab, Ipilimumab, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1379 | csv_row_number: 1379 | source_dataset: generated_additional
-- question: In Breast trials using combination therapy included in the meta-analysis, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination';

-- item_id: gen_row_1380 | csv_row_number: 1380 | source_dataset: generated_additional
-- question: In Breast trials using combination therapy included in the meta-analysis, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination';

-- item_id: gen_row_1381 | csv_row_number: 1381 | source_dataset: generated_additional
-- question: In Renal cell trials for Pembrolizumab using ICI+TKI, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+TKI';

-- item_id: gen_row_1382 | csv_row_number: 1382 | source_dataset: generated_additional
-- question: In Multiple Myeloma trials for Pembrolizumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Multiple Myeloma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1383 | csv_row_number: 1383 | source_dataset: generated_additional
-- question: In Head and Neck trials for Pembrolizumab included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1384 | csv_row_number: 1384 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials for Ipilimumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1385 | csv_row_number: 1385 | source_dataset: generated_additional
-- question: In Urothelial trials for Atezolizumab with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Urothelial' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_1386 | csv_row_number: 1386 | source_dataset: generated_additional
-- question: In Urothelial trials in Phase 3 for Durvalumab, Tremelimumab with chemotherapy control, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Urothelial' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1387 | csv_row_number: 1387 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1388 | csv_row_number: 1388 | source_dataset: generated_additional
-- question: In Breast trials in Phase 2 using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1389 | csv_row_number: 1389 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1390 | csv_row_number: 1390 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1391 | csv_row_number: 1391 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1392 | csv_row_number: 1392 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1393 | csv_row_number: 1393 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1394 | csv_row_number: 1394 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1395 | csv_row_number: 1395 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1396 | csv_row_number: 1396 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Nivolumab, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1397 | csv_row_number: 1397 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1398 | csv_row_number: 1398 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1399 | csv_row_number: 1399 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1400 | csv_row_number: 1400 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1401 | csv_row_number: 1401 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1402 | csv_row_number: 1402 | source_dataset: generated_additional
-- question: In Multiple Myeloma trials in Phase 3 for Pembrolizumab using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Multiple Myeloma' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1403 | csv_row_number: 1403 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 for Pembrolizumab, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1404 | csv_row_number: 1404 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 for Pembrolizumab, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1405 | csv_row_number: 1405 | source_dataset: generated_additional
-- question: In Colorectal trials in Phase 3 using monotherapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Colorectal' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1406 | csv_row_number: 1406 | source_dataset: generated_additional
-- question: In Colorectal trials in Phase 3 using monotherapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Colorectal' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1407 | csv_row_number: 1407 | source_dataset: generated_additional
-- question: In Renal cell trials in Phase 3 for Pembrolizumab, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Renal cell' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1408 | csv_row_number: 1408 | source_dataset: generated_additional
-- question: In Multiple Myeloma trials in Phase 3 for Pembrolizumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Multiple Myeloma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1409 | csv_row_number: 1409 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1410 | csv_row_number: 1410 | source_dataset: generated_additional
-- question: In Gastric/GEJ trials for Pembrolizumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Gastric/GEJ' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1411 | csv_row_number: 1411 | source_dataset: generated_additional
-- question: In Urothelial trials in Phase 3 for Atezolizumab with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Urothelial' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1412 | csv_row_number: 1412 | source_dataset: generated_additional
-- question: For Nivolumab trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1413 | csv_row_number: 1413 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1414 | csv_row_number: 1414 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Atezolizumab using combination therapy, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1415 | csv_row_number: 1415 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1416 | csv_row_number: 1416 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1417 | csv_row_number: 1417 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1418 | csv_row_number: 1418 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1419 | csv_row_number: 1419 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1420 | csv_row_number: 1420 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1421 | csv_row_number: 1421 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1422 | csv_row_number: 1422 | source_dataset: generated_additional
-- question: In Head and Neck trials in Phase 3 for Pembrolizumab, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1423 | csv_row_number: 1423 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1424 | csv_row_number: 1424 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1425 | csv_row_number: 1425 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1426 | csv_row_number: 1426 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1427 | csv_row_number: 1427 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1428 | csv_row_number: 1428 | source_dataset: generated_additional
-- question: In Multiple Myeloma trials in Phase 3 using combination therapy, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Multiple Myeloma' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1429 | csv_row_number: 1429 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1430 | csv_row_number: 1430 | source_dataset: generated_additional
-- question: In Small Cell Lung trials in Phase 3 included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1431 | csv_row_number: 1431 | source_dataset: generated_additional
-- question: In Colorectal trials in Phase 3, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Colorectal' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1432 | csv_row_number: 1432 | source_dataset: generated_additional
-- question: In Colorectal trials in Phase 3, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Colorectal' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1433 | csv_row_number: 1433 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2 using ICI plus BRAFi+MEKi, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+BRAFi+MEKi';

-- item_id: gen_row_1434 | csv_row_number: 1434 | source_dataset: generated_additional
-- question: In Multiple Myeloma trials in Phase 3 with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Multiple Myeloma' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1435 | csv_row_number: 1435 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1436 | csv_row_number: 1436 | source_dataset: generated_additional
-- question: In Head and Neck trials for Durvalumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1437 | csv_row_number: 1437 | source_dataset: generated_additional
-- question: In Urothelial trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Urothelial' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1438 | csv_row_number: 1438 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1439 | csv_row_number: 1439 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1440 | csv_row_number: 1440 | source_dataset: generated_additional
-- question: In Breast trials using ICI+Chemo, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1441 | csv_row_number: 1441 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1442 | csv_row_number: 1442 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1443 | csv_row_number: 1443 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1444 | csv_row_number: 1444 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1445 | csv_row_number: 1445 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1446 | csv_row_number: 1446 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1447 | csv_row_number: 1447 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1448 | csv_row_number: 1448 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1449 | csv_row_number: 1449 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1450 | csv_row_number: 1450 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1451 | csv_row_number: 1451 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1452 | csv_row_number: 1452 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1453 | csv_row_number: 1453 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1454 | csv_row_number: 1454 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab, Tremelimumab using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab';

-- item_id: gen_row_1455 | csv_row_number: 1455 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1456 | csv_row_number: 1456 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 included in the meta-analysis, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1457 | csv_row_number: 1457 | source_dataset: generated_additional
-- question: In Colorectal trials using combination therapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Colorectal' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination';

-- item_id: gen_row_1458 | csv_row_number: 1458 | source_dataset: generated_additional
-- question: In Colorectal trials using combination therapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Colorectal' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination';

-- item_id: gen_row_1459 | csv_row_number: 1459 | source_dataset: generated_additional
-- question: For Pembrolizumab trials in Phase 2, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1460 | csv_row_number: 1460 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Atezolizumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_1461 | csv_row_number: 1461 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab using ICI+Chemo, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Type of combination", '')) = 'ICI+Chemo';

-- item_id: gen_row_1462 | csv_row_number: 1462 | source_dataset: generated_additional
-- question: In Head and Neck trials for Durvalumab, Tremelimumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Head and Neck' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab, Tremelimumab';

-- item_id: gen_row_1463 | csv_row_number: 1463 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 2 with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1464 | csv_row_number: 1464 | source_dataset: generated_additional
-- question: In Small Cell Lung trials with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes';

-- item_id: gen_row_1465 | csv_row_number: 1465 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1466 | csv_row_number: 1466 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 for Ipilimumab using combination therapy, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1467 | csv_row_number: 1467 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1468 | csv_row_number: 1468 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1469 | csv_row_number: 1469 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1470 | csv_row_number: 1470 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1471 | csv_row_number: 1471 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1472 | csv_row_number: 1472 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1473 | csv_row_number: 1473 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1474 | csv_row_number: 1474 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Durvalumab included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Durvalumab';

-- item_id: gen_row_1475 | csv_row_number: 1475 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1476 | csv_row_number: 1476 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, convert 'Type of therapy' into is_combination = true/false.
SELECT "Type of therapy"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of therapy", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1477 | csv_row_number: 1477 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, normalize the clinical setting to one of: neoadjuvant, adjuvant, perioperative, metastatic/advanced.
SELECT "Clinical setting"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Clinical setting", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1478 | csv_row_number: 1478 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, standardize the primary endpoint into one of OS, PFS, ORR, DFS, DOR, AE-rate, or Other.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1479 | csv_row_number: 1479 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 3 for Nivolumab, Ipilimumab, extract the trial acronym from the trial name (e.g., KEYNOTE-xxx, CHECKMATE-xxx).
SELECT "Trial name"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial name", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1480 | csv_row_number: 1480 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Nivolumab, Ipilimumab using combination therapy included in the meta-analysis, normalize the combination type to standardized labels (e.g., ICI+Chemo, ICI+TKI, ICI+ICI).
SELECT "Type of combination"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Type of combination", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Name of ICI", '')) = 'Nivolumab, Ipilimumab';

-- item_id: gen_row_1481 | csv_row_number: 1481 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, classify overall follow-up maturity: 'mature' if ≥24 months, else 'immature' (or 'unknown' if missing).
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1482 | csv_row_number: 1482 | source_dataset: generated_additional
-- question: For Ipilimumab trials in Phase 3, bucket overall follow-up months into <12, 12–23, or ≥24.
SELECT "Follow-up duration for primary endpoint(s) in months | Overall"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Follow-up duration for primary endpoint(s) in months | Overall", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Included in MA", '')) = 'No' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1483 | csv_row_number: 1483 | source_dataset: generated_additional
-- question: In Esophageal/GEJ trials in Phase 3 using monotherapy, map the generic ICI name to its brand name.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Esophageal/GEJ' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1484 | csv_row_number: 1484 | source_dataset: generated_additional
-- question: In Esophageal/GEJ trials in Phase 3 using monotherapy, classify the ICI by target class from its generic name as PD-1, PD-L1, or CTLA-4.
SELECT "Name of ICI"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Name of ICI", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Esophageal/GEJ' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Monotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1485 | csv_row_number: 1485 | source_dataset: generated_additional
-- question: In Bladder trials for Pembrolizumab included in the meta-analysis, extract the dosing schedule from the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Bladder' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1486 | csv_row_number: 1486 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials in Phase 2 for Atezolizumab with chemotherapy control, list the specific cytotoxic drugs from the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 2';

-- item_id: gen_row_1487 | csv_row_number: 1487 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, identify whether cisplatin or carboplatin was used in the treatment regimen.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1488 | csv_row_number: 1488 | source_dataset: generated_additional
-- question: In Hepatocellular trials for Atezolizumab included in the meta-analysis, bucket trial phase into early (1/1b/2) vs late (3/4).
SELECT "Trial phase"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Trial phase", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Hepatocellular' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Atezolizumab';

-- item_id: gen_row_1489 | csv_row_number: 1489 | source_dataset: generated_additional
-- question: In Breast trials in Phase 3 for Chemotherapy with chemotherapy control, identify the specific regimen name(s) represented in the control regimen.
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Breast' AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Name of ICI", '')) = 'Chemotherapy' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1490 | csv_row_number: 1490 | source_dataset: generated_additional
-- question: For Ipilimumab trials with chemotherapy control included in the meta-analysis, identify the chemotherapy backbone from the control regimen (e.g., FOLFOX/CAPOX).
SELECT "Control regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Control arm", '')) = 'Chemo' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1491 | csv_row_number: 1491 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, determine whether the listed endpoint is primary or secondary based on the endpoint text.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1492 | csv_row_number: 1492 | source_dataset: generated_additional
-- question: In Melanoma trials in Phase 3 using combination therapy included in the meta-analysis, list additional agents in the treatment regimen beyond the ICI.
SELECT "Treatment regimen"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Treatment regimen", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Melanoma' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Monotherapy/combination", '')) = 'Combination' AND TRIM(COALESCE("Trial phase", '')) = 'Phase 3';

-- item_id: gen_row_1493 | csv_row_number: 1493 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, construct a PubMed URL from the PubMed ID.
SELECT "PubMed ID"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("PubMed ID", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1494 | csv_row_number: 1494 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, for composite or co-primary endpoints, list the individual components from the primary endpoint text.
SELECT "Primary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Primary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1495 | csv_row_number: 1495 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, bucket the publication year into: ≤2014, 2015–2018, ≥2019.
SELECT "Year"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Year", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1496 | csv_row_number: 1496 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, bucket total sample size as small(<100), medium(100–299), or large(≥300).
SELECT "Total sample size"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Total sample size", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1497 | csv_row_number: 1497 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, interpret the PD-L1 requirement flag as boolean true/false.
SELECT "Is PD-L1 positivity inclusion criteria"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Is PD-L1 positivity inclusion criteria", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1498 | csv_row_number: 1498 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, categorize number of arms as 1-arm, 2-arm, or ≥3-arm.
SELECT "Number of arms"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Number of arms", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1499 | csv_row_number: 1499 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, classify the control arm as active, placebo, or best supportive care.
SELECT "Control arm"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Control arm", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

-- item_id: gen_row_1500 | csv_row_number: 1500 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Ipilimumab included in the meta-analysis, from the secondary endpoint text flag if immune-related adverse events (irAEs) were explicitly assessed.
SELECT "Secondary endpoint"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Secondary endpoint", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Ipilimumab';

-- item_id: gen_row_1501 | csv_row_number: 1501 | source_dataset: generated_additional
-- question: In Non-Small Cell Lung trials for Pembrolizumab included in the meta-analysis, convert 'Original/Follow up' status into a boolean is_follow_up.
SELECT "Originial publication or Follow-up"
FROM clinical_trials
WHERE LOWER(TRIM(COALESCE("Originial publication or Follow-up", ''))) NOT IN ('', 'none', 'null', 'nan') AND TRIM(COALESCE("Cancer type", '')) = 'Non-Small Cell Lung' AND TRIM(COALESCE("Included in MA", '')) = 'Yes' AND TRIM(COALESCE("Name of ICI", '')) = 'Pembrolizumab';

