# The Unix Archive

The Unix Archive is available via various protocols from several sites. We would love to have more mirrors of this archive. If you could provide a mirror of this site, please let Warren Toomey (_wkt @ tuhs.org_) know.

## Web Access

Web access to the Unix Archive is available from:

  * [https://www.tuhs.org/Archive](https://www.tuhs.org/Archive) in the U.S.
  * [https://ftp.math.utah.edu/pub/mirrors/minnie.tuhs.org/](https://ftp.math.utah.edu/pub/mirrors/minnie.tuhs.org/) in the U.S.
  * [https://unix.litescript.net/Archive/](https://unix.litescript.net/Archive/) in the U.S.
  * [https://sunsite.icm.edu.pl/packages/UnixArchive/](https://sunsite.icm.edu.pl/packages/UnixArchive/) in Poland.
  * [https://ftp.fibranet.cat/UnixArchive/](https://ftp.fibranet.cat/UnixArchive/) in Catalonia.
  * [https://unix-archive.eu/](https://unix-archive.eu/) in Germany.
  * [https://ftp.sdaoden.eu/www.tuhs.org/](https://ftp.sdaoden.eu/www.tuhs.org/) in Germany.
  * [https://ftp.uni-sofia.bg/UnixArchive/](https://ftp.uni-sofia.bg/UnixArchive/) in Bulgaria.

## FTP Access

Anonymous FTP access to the Unix Archive is available from:

  * [ftp://www.tuhs.org/UnixArchive](ftp://www.tuhs.org/UnixArchive) in the U.S.
  * [ftp://ftp.fibranet.cat/pub/UnixArchive](ftp://ftp.fibranet.cat/pub/UnixArchive) in Catalonia.
  * [ftp://sunsite.icm.edu.pl/vol/rzm2/UnixArchive](ftp://sunsite.icm.edu.pl/vol/rzm2/UnixArchive) in Poland.
  * [ftp://ftp.uni-sofia.bg/UnixArchive/](ftp://ftp.uni-sofia.bg/UnixArchive/) in Bulgaria.


# Rsync Access

The Unix Archive can also be accessed via an rsync server on www.tuhs.org. See the [rsync web page](https://rsync.samba.org/) for details on how to obtain a client.

The rsync access is divided into a number of categories in order to ease the load on the Unix Archive server. The categories are:

|**Name**   |**Holds**   |**Size (Megs)**   |
|-----------|------------|------------------|
|UA_Root |root files |500M |
|UA_Applications |Applications directory |860M |
|UA_Distributions |Unix distributions |2.6G |
|UA_Documentation |Unix documentations |4.9M |
|UA_Tools |Tools to work on old systems |20M |
|Unix_Usenet|Usenet articles relevant to Unix | 2.3G |

You can use rsync to mirror each section. To mirror the complete archive, you would issue the following commands:

<code>
mkdir Applications Distributions Documentation Tools

rsync -avz www.tuhs.org::UA_Root   .
rsync -avz www.tuhs.org::UA_Applications     Applications
rsync -avz www.tuhs.org::UA_Distributions    Distributions
rsync -avz www.tuhs.org::UA_Documentation    Documentation
rsync -avz www.tuhs.org::UA_Tools            Tools
</code>

<br>
