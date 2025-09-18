# base image
FROM python:3.10-slim-bullseye

# workdir
WORKDIR /app

# copy project
COPY . /app

# Update pip before installing dependencies
RUN pip install --no-cache-dir --upgrade pip

# install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# expose port
EXPOSE 8080

# run the application
CMD ["python3", "app.py"]