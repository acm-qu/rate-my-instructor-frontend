FROM node:26-alpine

# Create a folder in the container to work with
WORKDIR /frontend

# Copy everything from here to the container
COPY . .

# Install packages using pnpm
RUN npm install -g pnpm && CI=true pnpm install

# Port used by the frontend
EXPOSE 3000
ENV PORT=3000

# Run the app in dev mode
CMD ["pnpm", "run", "dev"]
