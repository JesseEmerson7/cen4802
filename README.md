# cen4802 Task Manager

> This Java Spring Boot task manager lets you add tasks, mark them complete or favorite, assign due dates, and delete them from a browser-based UI.

## Contact

Jesse Emerson - jesseemerson7@gmail.com

Project Link: [https://github.com](https://github.com)

## Continuous Integration

GitHub Actions runs the Gradle build and JUnit tests for every push and pull request,
packages the Spring Boot application as a JAR, builds a Docker image, and runs an
automated k6 performance test against that image. It uploads the JAR and
performance summary as workflow artifacts. Pushes to `main` also publish the
tested image to GitHub Container Registry.

## Terraform Infrastructure as Code

The project includes a local Docker-based Terraform configuration and a
final-project implementation and recording guide:

- [DevOps final project guide](DEVOPS_FINAL_PROJECT_GUIDE.md)
- [Terraform configuration](terraform/)
