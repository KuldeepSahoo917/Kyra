
# Use Node.js Alpine image
FROM node:22-alpine

# Set working directory
WORKDIR /app

# Copy dependency files
COPY package*.json ./

# Install production dependencies only
RUN npm ci --omit=dev

# Copy backend source code
COPY . .

# Create directory for uploaded attachments
RUN mkdir -p src/uploads

# Set environment variables
ENV NODE_ENV=production
ENV PORT=5001

# Backend listens on port 5001
EXPOSE 5001

# Start backend
CMD ["node", "src/index.js"]
