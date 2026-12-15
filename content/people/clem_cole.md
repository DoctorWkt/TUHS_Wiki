# Clem Cole

Clem writes: As a CMU undergrad, I helped Ted Kowalski with the original
PDP 11/34 port to V6 and with fsck.  I wrote the original RK07 driver
(hk.c) for V6 and V7 with Dan Klein. I helped write the CMU EE tools to
support various microprocessors.  I wrote our first MOS 6502 assembler
and loader.  Others wrote similar ones; for instance, Mike Kubicar,
later known for Multics, wrote the Z80.  Guy Sotomayer did the Intel
8080 one; although I think that was hacked from an earlier 8008 one that
might have been written by Gary Levy.

Ted wrote a precursor to 'cu' that he called 'connect,'
as we had 2 serial ports with a terminal on
one at each station in the EE microprocessor lab. The serial console
was connected to the 11/34's serial interface.  I was also part of the
CMU group that converted ADVENT.FOR from the original PDP-10 FORTRAN
to ratfor (which was eventually converted to C) via the struct (1)
command; descendants of that work are still found in internet archives.

Also at CMU, I worked on what was called the CMU 'Distributed Front
End' using Intel Multibus cards and a 3M Xerox "pre-ethernet" [flavor],
borrowing from the then-settling IP and TCP standards [designed by Andy
Bechtolsheim; IIRC, Andy was part of that team before he went to Stanford
and designed the Stanford University Network Terminal].

When I moved
to Tektronix, I brought that "pre-final TCP" SW with me, took and, with
Stan Smith, using the now-released final RFC for IP and RCFs and the
CMU C reference, wrote the original IP/TCP for VMS (in BLISS), which
lives on the Internet as sources today as the CMU/Tektronix IP/TCP.
Teklabs was 3Com's first customer and connected it to their 'UNET' TCP
stack running on my PDP-11/70 (teklabs) [I've mentioned this before I
hope I can find it in my unsorted boxes in the basement, but somewhere I
have the mailing envelope for the magtape with a Dec 32 postmark on it
- 3Com had a VC funding requirement of 'FCS' by the end of the year].

Also, while at Tek, I wrote the original support for the Able "ENABLE"
alternate MMU for Unibus systems to break the 256K-byte limit (the paper
for the same was given at an early USENIX and is searchable).  While the
code is no longer used, it can still be found 2.XBSD implementations
start with 2.8.

I was also the person behind the original 10 or so
USENET sites, connecting teklabs to UCBVAX and DECVAX.  Went back to grad
school, and while at Berkeley, I am most famous for writing the sockets
networking talk(1) program with Peter Moore.  I am also responsible for
the jive(1) filter [now recreated as the GNU dialexer], which was written
as a joke on my thesis advisor, and the full story (which is amusing)
can be found elsewhere.
