# Integration of *Argo CD*

*Argo CD* is an modern tool to manage in a declarative way the
continuous delivery of Kubernetes cluster. It integrate many features
that goes well beyond the necessity of this project, nevertheless it
can help to evolve it toward the standard gold of an industrial
product. Other similar tools exist but apparently *Argo CD* is the
most natural choice when Kubernetes is concerned.

In this project I use *Argo CD* to apply changes on the manifests of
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

Note that despite this configuration can work when applied the first
time, it can give errors when the laptop is restarted. Indeed, the
`helm` provider availability is checked when the infrastructure is
planned, but it could happen that the `control plane` is not yet
running even if is _planned_ to become running, so the result is a
*terraform* error at the *terraform* planning. 
It is interesting that, just because this error is thrown at planning
stage, it is not possible to fix it with a clause `depends_on` because
this last will just manage the application stage in order to perform
the access to `helm` just after the creation of the `control plane`. 
The cleanest way to resolve this *empasse* is to divide the
infrastructure in two layer: 
1. the main infrastructure that provide the VMs, volumes and the *K3s*
   cluster
2. the gitops layer that manage the `helm` provider and then the
   *gitea* server and *Argo CD*

## Installation of *gitea*
To allow *terraform* managing the creation of the *gitea* server, it is
sufficient to write down a [gitea.tf](../tf-minicluster/gitops/gitea.tf)
where the declaration of the needed resource is made explicit, and a
configuration file to tailoring the bundle to my need. This last takes
the form of the manifest
[gitea.yaml](../tf-minicluster/gitops/values/gitea.yaml) and it is
possible to activate or not some features or some particular type of
database. Indeed, in order to keep all the infrastructure as light as
possible, only the `SQLite` module is used. 
Another particularity of my approach, that depends on the fact that my 
cluster is a local one and resides in a laptop, is related on how the
*gitea* server is reachable from the browser of the host. Indeed I
modified the */etc/hosts* file in my laptop adding:
```
<pannerID>    gitea.<pannerID>.nip.io argocd.<pannerID>.nip.io
```
in this way I can fake a DNS service for all my calls to *gitea* and
*Argo CD* servers. 
To conclude this part, I create a repository on *gitea* that will be a
copy of this same *github* repository you are reading. When *Argo CD*
will be activate to keep stable the minicluster it will point to the
only interesting directory for the application :  [tf-minicluster/k3slurm/](../tf-minicluster/k3slum).


<!-- ## Installation of ArgoCD -->
