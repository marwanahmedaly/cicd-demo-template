# The official Jenkins image, plus Node.js for our app.
FROM jenkins/jenkins:2.580.3-lts-jdk21
COPY --from=node:24.22.3-bookworm-slim /usr/local/ /usr/local/node/
USER root
RUN ln -s /usr/local/node/bin/node /usr/local/bin/node \
 && ln -s /usr/local/node/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
 && mkdir /deploy && chown jenkins:jenkins /deploy
USER jenkins
