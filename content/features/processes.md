# The Unix Process Model

The Unix process model, with parent and child processes, is epitomised
by the four systems calls `fork()`, `exec()`, `exit()` and `wait()`.

These operations were not there at the beginning; they have an
interesting evolution.

In [The Evolution of the Unix Time-sharing System](https://www.nokia.com/bell-labs/about/dennis-m-ritchie/hist.html) paper, Dennis Ritchie writes:

>  The [Unix] process control scheme underwent considerable mutation
after PDP-7 Unix was already in use.

> Processes (independently executing entities) existed very early in
PDP-7 Unix. There were in fact precisely two of them, one for each of
the two terminals attached to the machine. There was no `fork()`, `wait()`,
or `exec()`. There was an `exit()`, but its meaning was rather different, as
will be seen. The main loop of the shell went as follows.

> 1. The shell closed all its open files, then opened the terminal special
  file for standard input and output (file descriptors 0 and 1).

> 2. It read a command line from the terminal.

> 3.  It linked to the file specifying the command, opened the file,
and removed the link. Then it copied a small bootstrap program to the
top of memory and jumped to it; this bootstrap program read in the file
over the shell code, then jumped to the first location of the command
(in effect an `exec()`).

> 4.  The command did its work, then terminated by calling `exit()`. The
`exit()` call caused the system to read in a fresh copy of the shell over
the terminated command, then to jump to its start (and thus in effect
to go to step 1).


> The structure of this process control scheme, with one process per
terminal, is similar to that of many interactive systems, for example
CTSS, Multics, Honeywell TSS, and IBM TSS and TSO. In general such
systems require special mechanisms to implement useful facilities such as
detached computations and command files; Unix at that stage didn't bother
to supply the special mechanisms. It also exhibited some irritating,
idiosyncratic problems. For example, a newly recreated shell had to
close all its open files both to get rid of any open files left by the
command just executed and to rescind previous IO redirection. Then it
had to reopen the special file corresponding to its terminal, in order
to read a new command line. There was no `/dev` directory (because no path
names); moreover, the shell could retain no memory across commands,
because it was reexecuted afresh after each command. Thus a further
file system convention was required: each directory had to contain
an entry `tty` for a special file that referred to the terminal of the
process that opened it. If by accident one changed into some directory
that lacked this entry, the shell would loop hopelessly; about the only
remedy was to reboot.

> Process control in its modern form was designed and implemented within a
couple of days. It is astonishing how easily it fitted into the existing
system; at the same time it is easy to see how some of the slightly
unusual features of the design are present precisely because they
represented small, easily-coded changes to what existed. A good example
is the separation of the `fork()` and `exec()` functions. The most common model
for the creation of new processes involves specifying a program for the
process to execute; in Unix, a forked process continues to run the same
program as its parent until it performs an explicit `exec()`. The separation
of the functions is certainly not unique to Unix, and in fact it was
present in the
[Berkeley time-sharing system](https://en.wikipedia.org/wiki/SDS_930),
which was well-known to
[Ken] Thompson. Still, it seems reasonable to suppose that it exists in Unix
mainly because of the ease with which `fork()` could be implemented without
changing much else. The system already handled multiple (i.e. two)
processes; there was a process table, and the processes were swapped
between main memory and the disk. The initial implementation of `fork()`
required only

> 1. Expansion of the process table

> 2. Addition of a `fork()` call that copied the current process to the disk
swap area, using the already existing swap IO primitives, and made some
adjustments to the process table.

> In fact, the PDP-7's `fork()` call required precisely 27 lines of assembly
code. Of course, other changes in the operating system and user
programs were required, and some of them were rather interesting and
unexpected. But a combined `fork()/exec()` would have been considerably more
complicated, if only because `exec()` as such did not exist; its function
was already performed, using explicit IO, by the shell.

> The `exit()` system call, which previously read in a new copy of the shell
(actually a sort of automatic `exec()` but without arguments), simplified
considerably; in the new version a process only had to clean out its
process table entry, and give up control.

> The new process control scheme instantly rendered some very valuable
features trivial to implement; for example detached processes (with
`&`) and recursive use of the shell as a command.

> Although the multiple-process idea slipped in very easily indeed, there
were some aftereffects that weren't anticipated. The most memorable of
these became evident soon after the new system came up and apparently
worked. In the midst of our jubilation, it was discovered that the `chdir`
(change current directory) command had stopped working. There was much
reading of code and anxious introspection about how the addition of `fork()`
could have broken the `chdir` call. Finally the truth dawned: in the old
system `chdir` was an ordinary command; it adjusted the current directory
of the (unique) process attached to the terminal. Under the new system,
the `chdir` command correctly changed the current directory of the process
created to execute it, but this process promptly terminated and had no
effect whatsoever on its parent shell! It was necessary to make `chdir` a
special command, executed internally within the shell.
