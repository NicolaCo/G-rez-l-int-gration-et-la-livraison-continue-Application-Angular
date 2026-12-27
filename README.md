# Olympic Participation Tracker

## Context

The **Olympic Participation Tracker** is an application designed to record and analyze countries' participation in the Olympic Games. It provides statistics on medals obtained by each country, helping users gain insights into historical performance. Although the application is currently in its early development stages, we aim to create a robust and user-friendly tool for Olympic enthusiasts.

## Technical Context

The application is built using **Angular 22** and relies on **npm** for package management. Angular offers a powerful framework for creating dynamic web applications, and npm simplifies the process of managing dependencies and scripts.

Summary:

- **NodeJS**: Tested with version 22.23.2 (Angular 22 requires `>=22.22.3`)
- **NPM**: Tested with version 10.9.8
- **NGINX**: Tested with version 1.27

## Getting Started

### Install dependencies

Run `npm i` in local development to install NodeJS dependencies. If you are installing the app on a CI environment prefer to use `npm ci`. you can also change npm cache directory to your working directory as following

```bash
npm ci --cache .npm --prefer-offline
```

## Development server

Run `ng serve` for a dev server. Navigate to `http://localhost:4200/`. The application will automatically reload if you change any of the source files.

### Build

Run `npm run build` to build the project. The build artifacts will be stored in the `dist/olympic-games-starter/browser/` directory.

### Test

To run tests and ensure the application's functionality, use the following command:

```bash
npm test
```

This runs the unit tests with the Angular unit-test builder (Vitest) in non-watch mode (`ng test --no-watch`). Our test suite covers critical components, ensuring stability and reliability.

### Packaging

To package the application for distribution, run:

```bash
npm pack
```

This will create a distributable package containing the compiled code and necessary assets.

### Deploy on nginx

The `Dockerfile` is a multi-stage build: the application is built inside the image with Node 22, then served by nginx. You can use the nginx config located in the `nginx` folder; it configures the root application folder as `/app`. A `.dockerignore` file keeps `node_modules`, `dist`, caches and `.git` out of the build context.

Build the image (the Angular build is performed during `docker build`, no local build needed):

```bash
docker build -t olympic-games-starter .
```

Run it:

```bash
docker run -p 8080:80 olympic-games-starter
```

Then open `http://localhost:8080/`.

```bash
# Build with step-by-step output
docker build --progress=plain -t olympic-games-starter .

# Full rebuild without cache
docker build --no-cache --progress=plain -t olympic-games-starter .

# Run in the background, check the response and the logs
docker run -d --name olympic-games-starter-verify -p 8080:80 olympic-games-starter
curl -I http://localhost:8080/
docker logs olympic-games-starter-verify

# Stop and clean up
docker rm -f olympic-games-starter-verify
docker rmi olympic-games-starter
docker builder prune
```

```bash
# If a build seems stuck: run only one build at a time (concurrent builds
# downloading the same base images block each other in BuildKit)
# Check for any running build
ps aux | grep '[d]ocker build'

# Pre-pull the base images
docker pull node:22-alpine
docker pull nginx:1.27-alpine
```

### Docker Compose

The `docker-compose.yml` file builds the image and runs the application on port `8080`, with a healthcheck on the nginx server.

```bash
# Build the image and start the container in the background
docker compose up -d --build

# Check the container state (should be "healthy")
docker compose ps

# Follow the nginx logs
docker compose logs -f app

# Stop the container and remove the network
docker compose down
```

Then open `http://localhost:8080/`.

### Publishing to GitLab Registry

To publish the application to a GitLab registry, follow these steps:

1. **Change Application Scope**:
   - Change the application scope for your new gitlab group. For example, if your repository url is `https://gitlab.com/your-gitlab-group-slug/olympic-games-starter` change the application name to `@your-gitlab-group-slug/olympic-games-starter`
   ```json
   {
      "name": "@your-gitlab-group-slug/olympic-games-starter",
      ...
   }
   ```
2. To publish, you need to create a file named `.npmrc` with the following content :

   ```ini
   @your-gitlab-group-slug:registry=https://gitlab.com/api/v4/projects/${GITLAB_PROJECT_ID}/packages/npm/
   //gitlab.com/api/v4/projects/${GITLAB_PROJECT_ID}/packages/npm/:_authToken="${GITLAB_TOKEN}"
   ```

3. **Set Environment Variables**:
   - Ensure that the following environment variables are specified:
     - `GITLAB_PROJECT_ID`: The ID of your GitLab project.
     - `GITLAB_TOKEN`: Your GitLab deploy token.
4. **Execute the Publish Command**:
   ```bash
   npm publish
   ```
   This will publish the package to your GitLab registry.
