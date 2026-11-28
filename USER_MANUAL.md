# User Manual

## Application
6-Axis Industrial Robotic Arm Tutor & Simulator

## Requirements
- Windows 11
- Python 3.12
- Internet connection for package installation; optional for live AI API use

## Installation
Follow the steps in README.md.

## How to use
1. Run `setup.bat` once to create the Python 3.12 environment and install dependencies.
2. Run `run.bat` to start the app. Alternatively, activate `.venv` and run `python -m streamlit run app.py`.
3. Open the local address shown in the terminal (usually http://localhost:8501).
4. In **Robot Studio**, move J1–J6 sliders.
5. Observe the 3D arm and live tool XYZ position.
6. In **Kinematics Lab**, enter a target XYZ position and calculate joint angles.
7. In **AI Robotics Tutor**, ask a robotics question. Configure `GROQ_API_KEY` through an environment variable or the local `.env` file; on Streamlit Community Cloud, add it to the app's private Secrets settings.
8. Use **Project Guide** to review the method and limitations.

## Suggested screenshots for submission
Capture:
- Full 3D simulator with six joint controls
- Live XYZ position
- Inverse kinematics result and target marker
- AI tutor answer
- Project Guide / limitations page

## Troubleshooting
- If `py` is not recognized, reinstall Python and select Add Python to PATH.
- If setup fails, confirm Python 3.12 and the Python Launcher are installed, then run `setup.bat` again.
- If packages fail to install, run `setup.bat` again to reinstall the project dependencies in its virtual environment.
