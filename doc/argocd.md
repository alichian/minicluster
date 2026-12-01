# Integration of ArgoCD

*Argo CD* is an modern tool to manage in a declarative way the
continuous delivery of Kubernetes cluster. It integrate many features
that goes well beyond the necessity of this project, nevertheless it
can help to evolve it toward the standard gold of an industrial
product. Other similar tools exist but apparently *Argo CD* is the
most natural choice when Kubernetes is concerned.

In this project I use *Argo CD* to apply changes on the manifestos of
the *K3s* server that run the minicluster. This changes are uploaded
as a git submission to a "repository of the truth" : just the core
base of *Argo CD*.

By construction *Argo CD* works coupled with git server, in this case
I choose *gitea* for its lighness. Both solutions can be managed and
installed in the *K3s* server trough *terraform*+*helm*. 

## Helm provider

As `dnf` and `apt` are the package managers of Fedora and Ubuntu Linux
distributions then `helm` is the package manager for a Kubernetes
cluster. From the *terraform* point of view is a provider that needs
to be specified in the [`main.tf`](../tf-minicluster/main.tf) close to
the other provider of this project : *libvirt*. In practice, this is
the minimal portion to be added in the
[`main.tf`](../tf-minicluster/main.tf) : 
```
# this is the helm provider specification
provider "helm" {
  kubernetes {
	config_path = "~/.kube/minicluster.yaml"
  }
}
```



## Installation of gitea
To allow *terraform* managing the creation of the gitea server, it is
sufficient to write down a [gitea.tf](../tf-minicluster/gitea.tf)
where the declaration of the needed resource is made explicit.


