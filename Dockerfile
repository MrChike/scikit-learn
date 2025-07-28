FROM python:3.10-bookworm

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set work directory
WORKDIR /code

# Install system dependencies needed for building scikit-learn
RUN apt-get update && apt-get -y upgrade && apt-get install -y python3-pip build-essential libffi-dev libssl-dev libblas3 liblapack3 gfortran apt-utils vim && rm -rf /var/lib/apt/lists/*

# Upgrade pip and install Python build tools and dev dependencies
RUN pip3 install --root-user-action=ignore --upgrade pip setuptools wheel
RUN pip3 install --root-user-action=ignore wheel numpy scipy cython meson-python ninja ipython

# Copy source code into the container
COPY . /code

# Default shell to bash
CMD ["bash"]
