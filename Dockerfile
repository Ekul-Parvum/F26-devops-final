# Import Node.js
# I'm using version 20. I think the latest version is 22 or 24,
# but this is what we used in a previous project - and as they say, if it ain't broke.
FROM node:20

# Move to or create the working directory
WORKDIR /usr/src/app

# So, if I under stand COPY currectly,
# This will copy package.json, and package-lock.json into the working directory of the VM
COPY package*.json ./

# We then install the needed Node.js stuff
# In this case, I'm not going to bother being picky about what Node.js stuff we want.
RUN npm install

# And then just copy everything - importantly the actual program - from the current directory to the working directory on the VM
COPY . ./
# But then, aren't we copying the package*.json files twice?
# A-ha! It doesn't make a copy of the packages. It just copies everything else.
# It seems that it is so that Docker doesn't have to re-copy everything in this if a package is 
# changed or vis versa. So if we changed server.js, then only this COPY command needs to be run again, 
# while the COPY package*.json command can just be left alone since the packages weren't changed.

# A brief glance in server.js showed it using port 3000, so I assume that is the one that should be exposed.
EXPOSE 3000

# Now, we use Node.js to run our lovely application
CMD ["node", "server.js"]