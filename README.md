# minikube-gui
![GitHub all releases](https://img.shields.io/github/downloads/kubernetes-sigs/minikube-gui/total)

A graphical interface for minikube.
This project is still in early stages, but you could try it on following these instructions:
Mind that minikube-gui is not signed yet, and you will get a warning.


### macOS
- Apple Silicon (M series): download the [latest ARM64 release](https://github.com/kubernetes-sigs/minikube-gui/releases/latest/download/minikube-gui-macos-arm64.dmg).
- Intel: download the [latest release](https://github.com/kubernetes-sigs/minikube-gui/releases/latest/download/minikube-gui-macos.dmg).
- Open and drag it to your Application folder.
- Exclude minikube-gui from signing warning by running :
```
 $ xattr -d com.apple.quarantine /Applications/minikube-gui.app
```

### Windows

- Download [latest release for windows](https://github.com/kubernetes-sigs/minikube-gui/releases/latest/download/minikube-gui-windows.zip)
- Unzip and run minikube-gui.exe

### Linux 

- Latest [release for Linux](https://github.com/kubernetes-sigs/minikube-gui/releases/latest/download/minikube-gui-linux.tar.gz)
- Untar and run minikube-gui



## Community, discussion, contribution, and support

minikube-gui is a Kubernetes [#sig-cluster-lifecycle](https://github.com/kubernetes/community/tree/master/sig-cluster-lifecycle) project.

* [**#minikube on Kubernetes Slack**](https://kubernetes.slack.com) - Live chat with minikube developers!
* [Contributing](https://minikube.sigs.k8s.io/docs/contrib/)
* [Development Roadmap](https://minikube.sigs.k8s.io/docs/contrib/roadmap/)

Join our meetings:
* [Bi-weekly office hours, Mondays @ 11am PST](https://tinyurl.com/minikube-oh)

### Code of conduct

Participation in the Kubernetes community is governed by the [Kubernetes Code of Conduct](code-of-conduct.md).

[owners]: https://git.k8s.io/community/contributors/guide/owners.md
[Creative Commons 4.0]: https://git.k8s.io/website/LICENSE
