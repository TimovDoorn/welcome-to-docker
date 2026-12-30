# ---- Stage 1: build the website ----
FROM node:22-alpine AS build

# The /app directory should act as the main application directory
WORKDIR /app

# Copy only the files that decide which dependencies get installed
COPY package*.json .npmrc ./

# Install dependencies (cached until one of the files above changes)
RUN npm ci

# Copy the source code after installing, because it changes most often
COPY ./src ./src
COPY ./public ./public

# Turn the React code into plain HTML, CSS and JS in /app/build
RUN npm run build

# ---- Stage 2: the final image, containing only what is needed to run ----
FROM node:22-alpine

WORKDIR /app

# Install serve, a small web server
RUN npm install -g --ignore-scripts serve@latest

# Take only the finished website from stage 1
COPY --from=build /app/build ./build

EXPOSE 3000

# Start the app using serve command
CMD [ "serve", "-s", "build" ]
