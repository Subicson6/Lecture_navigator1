# Lecture Navigator - YouTube RAG Explorer

A full-stack application for ingesting YouTube video transcripts and enabling semantic search with AI-powered Q&A.

---

## 🚀 QUICK START (For Non-Technical Users)

### Step 1: Install Prerequisites
1. **Install Python**: Download from https://www.python.org/downloads/ (version 3.10 or higher)
   - ✅ Check "Add Python to PATH" during installation
2. **Install Node.js**: Download from https://nodejs.org/ (version 18 or higher)

### Step 2: Setup the Application
1. Extract the ZIP file
2. **Double-click `SETUP.bat`** and wait (5-10 minutes)
3. Edit `backend\.env` file - add your API keys (ask the sender for these)

### Step 3: Run the Application
1. **Double-click `RUN.bat`**
2. Two black windows will open (don't close them!)
3. Open your browser and go to: **http://localhost:5173**

### Step 4: Stop the Application
- Close the window where you ran `RUN.bat`

---

## 🛠️ Manual Setup (For Technical Users)

### Prerequisites

- Python 3.10 or higher
- Node.js 18 or higher
- MongoDB Atlas account (free tier works)

### Setup Instructions

### 1. Backend Setup

```bash
cd backend

# Create virtual environment
python -m venv .venv

# Activate virtual environment
# On Windows:
.venv\Scripts\activate
# On Mac/Linux:
source .venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Create .env file (copy from .env.example and fill in your values)
cp .env.example .env
```

**Important**: Edit `backend/.env` and add your:
- MongoDB Atlas connection string (`MONGODB_URI`)
- API keys (OpenRouter, Google Gemini, YouTube Transcript API)

### 2. Frontend Setup

```bash
cd frontend1

# Install dependencies
npm install
```

### 3. Run the Application

**Terminal 1 - Backend:**
```bash
cd backend
.venv\Scripts\activate  # Windows
# source .venv/bin/activate  # Mac/Linux
uvicorn app.main:app --reload
```
Backend will run at: http://127.0.0.1:8000

**Terminal 2 - Frontend:**
```bash
cd frontend1
npm run dev
```
Frontend will run at: http://localhost:5173

## Features

- Ingest YouTube videos and extract transcripts
- Semantic search across video content
- AI-powered Q&A about video content
- Timestamp-based navigation
- Hybrid search (vector + keyword)

## API Documentation

Once the backend is running, visit:
- API Docs: http://127.0.0.1:8000/docs
- Health Check: http://127.0.0.1:8000/health

## Troubleshooting

**MongoDB Connection Error:**
- Ensure your MongoDB Atlas cluster is running
- Check that your IP is whitelisted in MongoDB Atlas
- Verify the connection string in `.env`

**Missing Dependencies:**
- Backend: Make sure virtual environment is activated before running
- Frontend: Run `npm install` if you see module errors

**Port Already in Use:**
- Backend: Change port with `uvicorn app.main:app --port 8001`
- Frontend: Vite will automatically suggest another port

## Project Structure

```
.
├── backend/
│   ├── app/
│   │   ├── main.py          # FastAPI application
│   │   ├── service.py       # RAG pipeline logic
│   │   ├── db.py            # MongoDB connection
│   │   └── config.py        # Configuration
│   ├── requirements.txt     # Python dependencies
│   └── .env.example         # Environment template
│
└── frontend1/
    ├── src/
    │   ├── components/      # React components
    │   └── lib/             # Utilities
    ├── package.json         # Node dependencies
    └── vite.config.ts       # Vite configuration
```

## Notes

- The `.venv`, `venv`, and `node_modules` folders are NOT included in the zip
- You must install dependencies as shown above
- Never commit your `.env` file (it contains secrets)
