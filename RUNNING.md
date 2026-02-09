# TaskFlow Application

This is a comprehensive task management application with both frontend and backend components.

## Project Structure

- `/` (root): Contains the main application files including the backend API and frontend
- `/backend`: Contains backend-specific files
- `/frontend`: Contains frontend-specific files (if separate)

## Running the Application

### Prerequisites

- Node.js (for frontend)
- Python 3.8+ (for backend)
- pip (Python package installer)

### Running the Backend

1. Navigate to the backend directory:
   ```bash
   cd /mnt/e/new_setup/sunday_hack-2
   ```

2. Install Python dependencies:
   ```bash
   pip3 install -r requirements.txt
   ```

3. Run the backend server:
   ```bash
   uvicorn main:app --reload --port 8000
   ```

   Or use the provided script:
   ```bash
   ./run_backend.sh
   ```

The backend will be available at `http://localhost:8000`.

### Running the Frontend

1. Navigate to the project root:
   ```bash
   cd /mnt/e/new_setup/sunday_hack-2
   ```

2. Install Node.js dependencies:
   ```bash
   npm install
   ```

3. Run the development server:
   ```bash
   npm run dev
   ```

The frontend will be available at `http://localhost:3000`.

## Environment Variables

Create a `.env.local` file in the root directory with the following variables:

```env
NEXT_PUBLIC_API_BASE_URL=http://localhost:8000
NEXT_PUBLIC_BASE_URL=http://localhost:3000
DATABASE_URL=your_database_url_here
SECRET_KEY=your_secret_key_here
```

## API Endpoints

The backend provides the following API endpoints:

- `GET /health` - Health check
- `POST /auth/signup` - User registration
- `POST /auth/login` - User login
- `GET /auth/me` - Get current user
- `GET /tasks` - Get all tasks for current user
- `POST /tasks` - Create a new task
- `GET /tasks/{task_id}` - Get a specific task
- `PUT /tasks/{task_id}` - Update a task
- `DELETE /tasks/{task_id}` - Delete a task
- `GET /tasks/stats/summary` - Get task statistics
- `POST /chat` - Chat with the AI assistant

## Features

- User authentication (signup/login)
- Task management (create, read, update, delete)
- Task prioritization (low, medium, high)
- AI-powered chat assistant for task management
- Responsive UI with Tailwind CSS
- Real-time task updates