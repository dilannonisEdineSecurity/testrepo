# Build stage
FROM node:24-slim AS build

# Install git for cloning dependencies
RUN apt-get update && apt-get install -y git

WORKDIR /app

# Copy package files
COPY package.json package-lock.json ./

# Accept the GitHub token as a build argument
ARG GITHUB_TOKEN

# Force HTTPS for GitHub dependencies by modifying package files
RUN sed -i 's|git+ssh://git@github.com|https://github.com|g' package.json package-lock.json

# Configure git to use the token for HTTPS
RUN git config --global url."https://${GITHUB_TOKEN}:x-oauth-basic@github.com/".insteadOf "https://github.com/"

# RUN npm cache clean --force 

# RUN rm -rf node_modules dist                                                                                                                      

# Install dependencies
RUN npm install

# Copy source code
COPY . .


# Build the application
RUN npm run build

# Substitute {{ IPG_URL }} placeholder in ipg.html with the build-time env value
RUN npm run substitute-env

# Prune devDependencies while git is still available (needed for git deps)
# RUN npm prune --omit=dev

# Production stage
FROM node:24-slim AS production

WORKDIR /app

# Copy built application and package files
COPY --from=build /app/dist ./dist
COPY --from=build /app/package.json ./package.json
COPY --from=build /app/package-lock.json ./package-lock.json

# Copy pruned node_modules (devDependencies removed in build stage where git is available)
COPY --from=build /app/node_modules ./node_modules


COPY --from=build /app/.env ./.env
COPY --from=build /app/public ./public

# Expose the application port
EXPOSE 8080

# Start the application
CMD ["node", "dist/main.js"]