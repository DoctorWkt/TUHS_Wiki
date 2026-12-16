# Hierarchical Filesystem

Hierarchical filesystems existed before Unix was created in 1969; both
the Multics and CTSS filesystems were hierarchical.

The earliest version of Unix (on the PDP-7) had directories, as noted
by Dennis Ritchie in [The Evolution of the Unix Time-sharing System](https://www.nokia.com/bell-labs/about/dennis-m-ritchie/hist.html)):



> Structurally, the file system of PDP-7 Unix was nearly identical to
[later Unix]. It had

> 1. An _i-list_: a linear array of i-nodes each describing a file. An
i-node contained less than it does now, but the essential information was
the same: the protection mode of the file, its type and size, and the list
of physical blocks holding the contents.

> 2. Directories: a special kind of file containing a sequence of names
and the associated i-number.

> The PDP-7 file system was in one way remarkably different: there were no
path names, and each file-name argument to the system was a simple name
(without '/') taken relative to the current directory. Links, in the usual Unix sense, did exist. Together with an elaborate set of conventions, they were the principal means by which the lack of path names became acceptable.

As there were no absolute pathnames, at creation time the PDP-7 filesystem placed a link to a _dd_ directory in each user's directory. In the "Evolution" paper, Dennis says that:

> _dd_ contained entries for the directory of each user. The _dd_ convention made the `chdir` command relatively convenient. It took multiple arguments, and switched the current directory to each named directory in turn. Thus

> `chdir dd ken`
> 
>  would move to directory `ken`.

_dd_ was thus the precursor to the current `..` concept.

In the "Evolution" paper, Dennis notes that:

> The first version of Unix for the PDP-11 represented a relatively minor advance over the PDP-7 system; writing it was largely a matter of transliteration. For example, there was no multi-programming; only one user program was present in core at any moment. On the other hand, there were important changes in the interface to the user: the present directory structure, with full path names, was in place.

