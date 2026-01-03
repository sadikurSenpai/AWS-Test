# Build stage
FROM python:3.11-slim AS builder

WORKDIR /app

# Upgrade pip
RUN pip install --upgrade pip

# Copy the requirements file
COPY requirements.txt .

# Install the dependencies to a specific directory (dest out the pulled things)
# We use --user to install to the user's home directory, which effectively isolates them
RUN pip install --user --no-warn-script-location -r requirements.txt

# Final stage
FROM python:3.11-slim

WORKDIR /app

# Copy the installed dependencies from the builder stage
COPY --from=builder /root/.local /root/.local

# Update PATH to include the installed binaries
ENV PATH=/root/.local/bin:$PATH

# Copy the application code
COPY . .

# Expose the port the app runs on
EXPOSE 8001

# Command to run the application using uvicorn
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8001"]
