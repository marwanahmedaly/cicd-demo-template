# CI/CD demo app

A tiny web page that we send through a Jenkins pipeline.

1. Press **Use this template** on GitHub and create your own **private** repository.
2. Clone your copy to your computer.
3. Start Jenkins and the two practice websites:

       docker compose -f classroom/compose.yaml up -d --build

| What | Address |
|---|---|
| Jenkins | http://localhost:8080 |
| Staging | http://localhost:8081 |
| Production | http://localhost:8082 |

You write the `Jenkinsfile` during the lessons.
