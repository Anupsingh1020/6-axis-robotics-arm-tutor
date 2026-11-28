# 6-Axis Robotics Arm Tutor

An interactive educational simulator for exploring the kinematics of a generic six-axis robotic arm. The app combines a Streamlit interface, a Plotly 3D visualization, and an optional AI-powered robotics tutor.

**Live demo:** [Launch the app](https://6-axis-robotics-arm-tutor-vxcicxn5u4oakcsxd4u5nf.streamlit.app/)

> **Safety notice:** This is a learning simulator, not an industrial controller or a safety-rated system. Its illustrative robot geometry is not calibrated to a real robot. Do not use it to control physical machinery.

## Features

- Adjust six revolute-joint angles and see the arm update in an interactive 3D view.
- Calculate tool position with forward kinematics using a standard Denavit–Hartenberg model.
- Estimate joint angles for a target XYZ position with numerical inverse kinematics.
- Explore motion-planning concepts and robotics learning material in the app.
- Optionally ask robotics questions using the Groq API.

Inverse kinematics in this project targets tool **position only**; it does not solve for tool orientation.

## Requirements

- Windows 11
- Python 3.12 and the Python Launcher (`py`)
- Internet access to install Python packages
- A Groq API key only if you want to use the live AI tutor

## Get started

1. Download or clone this repository and open its project folder.
2. Run `setup.bat`. It creates a Python 3.12 virtual environment at `%USERPROFILE%\AxisLab-6AxisTutor` and installs the dependencies.
3. Run `run.bat`.
4. Open the local URL shown in the terminal (usually <http://localhost:8501>).

The virtual environment is kept outside the project folder to avoid long-path issues in Windows and to keep generated files out of the repository.

## Optional: configure the AI tutor

1. Copy `.env.example` to `.env` in the project folder.
2. Add your own Groq API key to `GROQ_API_KEY` in `.env`.
3. Optionally set `GROQ_MODEL` to a model available to your Groq account. If omitted, the app uses `llama-3.3-70b-versatile`.
4. Restart the app.

The AI tutor sends prompts to Groq when used. API access may be subject to Groq's terms, quotas, and charges. **Never commit or share your `.env` file or API key.** `.env` is excluded by `.gitignore`.

The rest of the simulator can be used without an API key.

## Deploy on Streamlit Community Cloud

1. Sign in to [Streamlit Community Cloud](https://share.streamlit.io/).
2. Create an app from `Anupsingh1020/6-axis-robotics-arm-tutor`, branch `main`, and entry point `app.py`.
3. The deployed app is available at the [live demo](https://6-axis-robotics-arm-tutor-vxcicxn5u4oakcsxd4u5nf.streamlit.app/). It runs without a Groq key; the AI tutor needs the optional secret below.
4. To enable the AI tutor, open the deployed app's settings and add secrets:

   ```toml
   GROQ_API_KEY = "your-groq-api-key"
   GROQ_MODEL = "llama-3.3-70b-versatile"
   ```

   Enter your real key directly in Streamlit's private Secrets settings. Do not commit it to GitHub.

## Project structure

```text
6_Axis_Robotics_Arm_Tutor/
├── app.py                 # Streamlit application and kinematics
├── requirements.txt       # Python dependencies
├── setup.bat              # Create environment and install dependencies
├── run.bat                # Launch the application
├── README.md              # Project overview and setup
├── USER_MANUAL.md         # User instructions
├── TECHNICAL_REPORT.md    # Technical report
└── AI_PROMPT_RECORD.md    # AI prompt record
```

## Technical overview

- **Interface:** Streamlit
- **3D visualization:** Plotly
- **Numerical computation:** NumPy and SciPy
- **Kinematics:** homogeneous transformations using a standard DH parameter table; numerical least-squares inverse position kinematics
- **Optional AI tutor:** Groq API

The link dimensions and joint model are generic illustrative values defined in `app.py`; they do not represent a manufacturer's robot.

## Documentation

- [User manual](USER_MANUAL.md)
- [Technical report](TECHNICAL_REPORT.md)
- [AI prompt record](AI_PROMPT_RECORD.md)

## Limitations

This project is a software demonstration for education. It does not provide collision detection, robot dynamics, payload calculations, real-robot calibration, hardware communication, or safety monitoring. Validate kinematic results independently before relying on them for any real-world application.

## License

No license has been specified yet. Unless a license is added, standard copyright restrictions apply; please contact the repository owner before reusing or distributing this project.
