FROM node:18.20.8

# Install extra dependencies
RUN apt-get update && apt-get install -y \
    vim \
    zip \
    unzip \
    curl \
 && rm -rf /var/lib/apt/lists/*

# Update npm to latest
RUN npm update -g npm

# Change current user
USER node

EXPOSE 5173

# dev - на этапе установки проекта сюда - надо чтобы был дев - чтобы зайти в контейнер и запустить установку того что требует проект
CMD ["sh", "-c", "npm install && npm run dev -- --host"]

# prod
#CMD ["sh", "-c", "npm install && npm run build"]
