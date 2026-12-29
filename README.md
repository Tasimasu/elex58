# elex-docker is a containerised application to run Ericsson ELEX libraries. 
pull the files, build the image. (refer to the Dockerfile for details)

docker build -t elex58 .

run the container with the command below.
Replace C:\ELEX\CPI bit with the location of your CPI store on your local machine.

docker run -d --name elex58 -p 8081:80 --mount 'type=bind,source=C:\ELEX\CPI,target=/libraries,readonly' elex58

or in case of linux

docker run -d \
  --name elex58 \
  --restart unless-stopped \
  -p 8081:80 \
  --mount type=bind,source=/opt/elex/libraries,target=/libraries,readonly \
  elex58

if required for troubleshooting, remove the image:

docker rm -f elex58
