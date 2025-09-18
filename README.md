# How to run?
```
conda create -n test python=3.11 -y
conda activate test
pip install -r requirements.txt
```

# Build commands

```bash
docker ps                                       # See the list of all running contains
docker ps -a                                    # See the list of all containers
docker rm <hash>                                # Remove the specified container
docker rm $(docker ps -a -q)                    # Remove all the containers
docker images -a                                # See all the images
docker rmi <imagename>                          # Remove the specified image
docker rmi $(docker images -q)                  # Remove all the images
```

## Docker custom image
```bash
docker build -t khanm2004/dockercal:latest .
docker run -p 8080:8080 khanm2004/dockercal:latest
docker run -d -p 8080:8080 khanm2004/dockercal:latest
```

## Push to DockerHub

```bash
docker login
docker push khanm2004/dockercal:latest
```