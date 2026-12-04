# Candidate and documents

- **Profile**: A candidate's reusable personal details, career text, skills, languages and past letters; its field names retain compatibility with old Easy Apply backups.
- **Career text**: The profile's `experience` field, containing the source CV material without contact details.
- **Extra skills**: Skills not on the source CV that the AI may use when tailoring it.
- **Application**: A saved generation for one job ad, including the AI result, redacted material sent, baseline measures and editable CV and cover-letter HTML; not a record of submitting a job application.
- **History**: The user's saved applications, shown as summaries and included in backups.
- **Theme**: A per-device visual style for the CV and letter preview and PDF, not the document language.

# Tailoring and review

- **Keyword**: A term from the job ad, optionally with equivalent spellings or translations; older history may store it as a plain string.
- **Coverage**: Which ad keywords appear in text, including their variants; baseline coverage is measured against the profile before tailoring.
- **Gap**: A job requirement the generated result identifies as missing from the candidate's material, not proof the candidate lacks it.
- **Enhance CV**: Suggestions to add user-confirmed keywords or gaps to the profile as skills or career-text bullets; suggestions are reviewed before saving.
- **Redaction**: Replacing personal details with placeholders before sending material to the AI; details are restored locally in rendered documents.
- **ATS**: Applicant tracking system; the documents use readable text and standard headings to help automated parsing.
