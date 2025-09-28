# Homework 1: Creating a Docker Container for Data Science

**Objective**
Your task is to create a Docker container that will serve as an environment for data science projects. This will involve writing a Dockerfile, building the Docker image, and running a Docker container.

**Instructions**

**Write a Dockerfile** [3 points]

- Start with a base image, such as `python:3.11-slim-bookworm`.
- .Ensure we have an up to date baseline and install any OS dependencies.
- Add a user named app (non-root).
- Set the working directory to /app.
- Use `RUN` commands to install necessary packages, , including uv. 
- Use `uv` for Python package installations.
- Ensure you are running `uv sync` so that we can build and run your Dockerfile with all the python packages
- Set your ENTRYPOINT to `/bin/bash`
- Set your CMD to: `source /app/.venv/bin/activate && exec bash`

**Write a Python Script** [0.5 points]

- Write `regression.py` that uses `klearn.linear_model.LinearRegression` to predict the dependent variable.
- Use the `diabetes` data from the `datasets` module in `sklearn`.
- Make sure to print the predictions at the end.

**Submission Files** [0.5 points]

Your submission repo should contain:

```
   |-student-name-hw1
     |-Dockerfile 
     |-pyproject.toml
     |-uv.lock
     |-regression.py
     |-test.py
```

**Testing**
Create a file called `test.py` with the following content:

```
# Q1
import sys
version_info = sys.version_info
output = str(version_info.major) + "." + str(version_info.minor)
assert output == "3.11"

# Q2
from sklearn import datasets, linear_model
import numpy as np

# Load the diabetes dataset
diabetes_X, diabetes_y = datasets.load_diabetes(return_X_y=True)
assert True == True
```

 

You can test your work inside the container using the `test.py`.  

**Submission**

- Submit your zipped folder (`student-name-hw1`) with above code files to Canvas
