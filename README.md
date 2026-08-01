# IPC NLP — Aerospace Alloy Information Extraction

A Dockerized NLP and document-processing application that extracts alloy compositions and material properties from aerospace research papers and converts them into structured CSV and Excel datasets.

This project was developed during an AI research internship at the Department of Materials and Manufacturing, Jönköping University, Sweden.

## Problem

Important information about aerospace alloys is often distributed across paragraphs and tables in scientific PDF documents. Manually identifying alloy compositions, mechanical properties, thermal properties, and processing conditions is time-consuming and difficult to scale.

This application automates the document-processing workflow and presents the extracted information in a searchable Streamlit interface.

## Key Features

- Upload one or more scientific PDF documents
- Extract raw text and tables from PDFs
- Clean and segment document text
- Identify alloy compositions and material properties
- Combine text-based and table-based features
- Generate structured CSV and Excel datasets
- Search, filter, and inspect results through Streamlit
- Run the complete application using Docker

## Processing Pipeline

The application runs the following stages:

1. Scan the uploaded research papers
2. Extract raw text and document content
3. Clean and segment the extracted text
4. Extract tables using PDFPlumber and Camelot
5. Extract features from tables
6. Extract features from text
7. Combine the extracted information into a final dataset

## Project Structure

```text
IPC_NLP/
├── app.py
├── Dockerfile
├── requirements.txt
├── Dataset/
│   ├── clean/
│   ├── features/
│   ├── raw/
│   ├── tables/
│   ├── final_dataset.csv
│   └── final_dataset.xlsx
├── Research_Paper/
└── Script/
    ├── 00_scan_papers.py
    ├── 01_extract_raw_content.py
    ├── 02_clean_text.py
    ├── 03_extract_tables.py
    ├── 03b_extract_tables_camelot.py
    ├── 04_extract_Table_features.py
    ├── 05_extract_text_features.py
    └── 06_build_final_dataset.py
```

## Run with Docker

### Requirements

- Git
- Docker Desktop

### Installation

Clone the repository:

```bash
git clone https://github.com/Ameenatcs/IPC_NLP.git
cd IPC_NLP
```

Build the Docker image:

```bash
docker build -t ipc-nlp .
```

Run the application:

```bash
docker run -p 8501:8501 ipc-nlp
```

Open the application in your browser:

```text
http://localhost:8501
```

## Run Locally

Install the required Python packages:

```bash
pip install -r requirements.txt
```

Start the Streamlit application:

```bash
streamlit run app.py
```

Then open:

```text
http://localhost:8501
```

## Using the Application

1. Upload one or more research papers in PDF format.
2. Select **Run pipeline (00 → 06)** to process the available documents.
3. Select **Clean & run** when you want to remove intermediate results and rebuild the dataset.
4. Review, search, and filter the extracted information in the Streamlit interface.

The final datasets are generated as:

```text
Dataset/final_dataset.csv
Dataset/final_dataset.xlsx
```

## Technology Stack

- Python
- Streamlit
- Pandas and NumPy
- PDFPlumber
- Camelot
- PyPDF2
- NLTK
- Docker
- CSV and Excel

## Current Limitations

- Extraction quality depends on the formatting and quality of the source PDFs.
- Complex or scanned tables may require additional preprocessing.
- Automatically extracted properties should be validated before use in scientific or engineering decisions.

## Future Improvements

- Add evaluation metrics using manually labelled documents
- Improve extraction from scanned and irregular tables
- Add entity normalisation for alloy names and measurement units
- Add automated tests and continuous integration
- Support additional scientific document formats
