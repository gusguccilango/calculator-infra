# calculator-infra
This is repo related with Cloud Formation Work to deploy an EC2 inside the AWS
# How to run this code
Run node backend/app.js
# Steps to create an Front End Image
docker build -t image-frontend ./frontend
# Steps to create a container
docker container run --name calculator-frontend -p 8080:80 image-frontend
# How to get into the container 
docker exec -it calculator-postgres psql \
-U calculator_user \
-d calculator
SELECT * FROM calculations;

#Commands 
\l
\dt
\q

# Steps to create the backend container
docker build -t calculator-backend ./backend
# Steps to create a container
docker run -d \
  --name calculator-backend \
  -p 3000:3000 \
  calculator-backend

#Steps to check the logs
docker logs calculator-backend
# Connect backend container to the same network
docker network connect calculator-network calculator-backend

# Database Container
# Create Network
docker network create calculator-network
# Create Container
docker run -d \
  --name calculator-postgres \
  --network calculator-network \
  -e POSTGRES_DB=calculator \
  -e POSTGRES_USER=calculator_user \
  -e POSTGRES_PASSWORD=calculator_password \
  -p 5432:5432 \
  -v calculator-postgres-data:/var/lib/postgresql/data \
  postgres:17

  # SQL STATEMENT TO CREATE THE TABLE
CREATE TABLE IF NOT EXISTS calculations (
    id BIGSERIAL PRIMARY KEY,
    number1 DOUBLE PRECISION NOT NULL,
    number2 DOUBLE PRECISION NOT NULL,
    result DOUBLE PRECISION NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

docker compose build frontend
docker compose up -d --no-deps frontend

# Get into psql container
sudo docker exec -it postgres-container psql -U calculator_user -d calculator

# Execute directly
sudo docker exec postgres-container \
  psql -U calculator_user -d calculator \
  -c 'SELECT * FROM public.calculations ORDER BY id DESC;'

# Check Network in Docker
docker network ls
# Check if a container is associated with a network  
docker inspect calculator-postgres \
  --format '{{json .NetworkSettings.Networks}}'

# Connect the calculator Database into claculator-network
docker network connect calculator-network calculator-postgres


# Test ssh connection
ssh -vvv -o ConnectTimeout=10 \
  -i "AsustoAWS.pem" \
  ubuntu@18.119.125.11


# Git
git config --global user.name "GusFromEc2"
git config --global user.email "gmabuap@gmail.com"

# Install Docker
sudo apt install -y docker.io
sudo systemctl enable --now docker

# Add docker 
sudo usermod -aG docker "$USER" - Add current linux user to docker group, permits the user to communicate with the docker daemon
newgrp docker

# Inserting values directly
curl -X POST http://localhost:3000/add \
  -H "Content-Type: application/json" \
  -d '{"number1":10,"number2":5}'

# Install docker compose
  sudo apt update
  sudo apt install -y docker-compose

# run docker compose
docker compose up -d
docker compose version
# Remove container and images except the persistant data
docker compose down --rmi all
# Remove containers and keep images
docker compose down

# Recreate a specific image
docker compose build frontend

# Create container
docker compose up -d --no-deps frontend
Si algo cambio actualiza el contenedor sino existe el contenedor lo crea

# Connect using private file
ssh -i ~/.ssh/my-key.pem ec2-user@54.123.45.67

#### Terraform. Commands ###
### GCP Commands ###
# Set project
gcloud config set project gcp-calculator-516805
gcloud config get-value project
# authenticate
gcloud auth application-default login

#Use remote tfstate
terraform init -reconfigure \
  -backend-config="bucket=bucketgcpgdc" \
  -backend-config="prefix=calculator/dev"


# Clean large files
git filter-branch --force \
  --index-filter \
  'git rm -r --cached --ignore-unmatch infrastructure/gcp/.terraform' \
  --prune-empty \
  origin/feat/gma/webpage001-initialize-setuo..HEAD

# Install Docker and Git

Set up Docker's apt repository.


# Add Docker's official GPG key:
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/debian
Suites: $(. /etc/os-release && echo "$VERSION_CODENAME")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Install gitsudo  apt-get install git
sudo  apt-get install git

# sudo docker commands