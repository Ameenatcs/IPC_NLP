IPC NLP – PDF to Dataset App
============================

This app lets you:
- Upload research PDFs about aerospace alloys
- Automatically extract tables and text
- Generate a final dataset (CSV & Excel) with alloy compositions and properties

You do NOT need Python or any libraries. Only Docker Desktop.


1. Requirements
----------------
1) Windows 10 or 11
2) Docker Desktop installed and running

Download Docker Desktop:
https://www.docker.com/products/docker-desktop/

After installation, open Docker Desktop and make sure it says:
"Engine running" at the bottom left.


2. Folder Structure
--------------------
After unzipping, you should have:

IPC_NLP
 ├─ run_app.bat
 └─ IPC_Trail8
     ├─ app.py
     ├─ Dockerfile
     ├─ requirements.txt
     ├─ Dataset/
     ├─ Research_Paper/
     └─ Script/


3. How to Start the App (One Click)
------------------------------------
1) Open the folder: IPC_NLP
2) Double-click:  run_app.bat
3) A black window will open and:
   - Build the app (first time may take a few minutes)
   - Start the app inside Docker

4) When you see this message:

   "You can now view your Streamlit app in your browser.
    URL: http://0.0.0.0:8501"

5) Open your browser (Chrome/Edge) and go to:

   http://localhost:8501


4. How to Use the App
----------------------
1) On the left sidebar:
   - Upload one or more PDF files (research papers).
     These are saved into IPC_Trail8/Research_Paper.

2) In the sidebar, click:
   - "Run pipeline (00 → 06)"  to process with existing data, or
   - "Clean & run" to delete old intermediate data and rebuild everything.

3) Wait for the pipeline to finish.
   - The main page will show the final dataset.
   - You can filter, search, and inspect each row.

4) The final dataset is saved to:

   - IPC_Trail8/Dataset/final_dataset.csv
   - IPC_Trail8/Dataset/final_dataset.xlsx

You can open these files directly in Excel or any other tool.


5. Stopping the App
--------------------
- Close the browser tab if you like.
- Then close the black window (command prompt).
  This will stop the Docker container.
- Your data in the Dataset/ folder remains saved on disk.


6. Common Issues
-----------------
• Browser does not open the app:
  - Check that Docker Desktop is running ("Engine running").
  - Make sure the black window shows the "You can now view..." message.
  - Then open:  http://localhost:8501

• Port already in use:
  - If you had another Streamlit or Docker app using port 8501,
    close that first, then run run_app.bat again.


