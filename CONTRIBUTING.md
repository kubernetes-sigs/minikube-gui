# Contributing Guidelines

Welcome to Kubernetes. We are excited about the prospect of you joining our [community](https://git.k8s.io/community)! The Kubernetes community abides by the CNCF [code of conduct](code-of-conduct.md). Here is an excerpt:

_As contributors and maintainers of this project, and in the interest of fostering an open and welcoming community, we pledge to respect all people who contribute through reporting issues, posting feature requests, updating documentation, submitting pull requests or patches, and other activities._

## Getting Started

We have full documentation on how to get started contributing here:

<!---
If your repo has certain guidelines for contribution, put them here ahead of the general k8s resources
-->

- [Contributor License Agreement](https://git.k8s.io/community/CLA.md) Kubernetes projects require that you sign a Contributor License Agreement (CLA) before we can accept your pull requests
- [Kubernetes Contributor Guide](https://git.k8s.io/community/contributors/guide) - Main contributor documentation, or you can just jump directly to the [contributing section](https://git.k8s.io/community/contributors/guide#contributing)
- [Contributor Cheat Sheet](https://git.k8s.io/community/contributors/guide/contributor-cheatsheet) - Common resources for existing developers

## Mentorship

- [Mentoring Initiatives](https://git.k8s.io/community/mentoring) - We have a diverse set of mentorship programs available that are always looking for volunteers!

<!---
Custom Information - if you're copying this template for the first time you can add custom content here, for example:

## Contact Information

- [Slack channel](https://kubernetes.slack.com/messages/kubernetes-users) - Replace `kubernetes-users` with your slack channel string, this will send users directly to your channel. 
- [Mailing list](URL)

-->

## Usage

### Prerequisites

- minikube setup and available on your path, follow the [Getting Start doc](https://minikube.sigs.k8s.io/docs/start/) if not already done

### Running

#### From binary (end-user)

View our documentation for downloading and running the GUI: [Setting Up minikube GUI](https://minikube.sigs.k8s.io/docs/tutorials/setup_minikube_gui/)

#### From Qt Creator

Open in [Qt Creator](https://doc.qt.io/qtcreator/) via:

```shell
qtcreator minikube.pro
```
* Note: This project is currently configured to use Qt 5 and will not work with Qt 6. If using Qt Creator, please use the following link to learn how to add Qt 5 to Qt Creator: https://doc.qt.io/qtcreator/creator-project-qmake.html

#### From Command Line

```console
$ qmake
$ make
...
$ ./minikube
```

### Pull request screenshots

The Linux, macOS, and Windows workflows capture the main window for pull
requests using an empty, simulated minikube profile list. Each build links its
screenshot artifact in the job summary. After a successful build, a separate
default-branch workflow publishes the screenshot to the public `ci-screenshots`
branch and embeds it in a comment and its own job summary, including for pull
requests from forks. The branch keeps screenshot history and must allow the
workflow token to push.
Screenshots are produced by pull request code and should not be treated as
trusted. Artifact downloads require GitHub sign-in. The publishing workflow
must be present on the default branch before it can run.

