# PSFortune

PSFortune is a simple module that mimics the behvior of the Unix Fortune program (https://en.wikipedia.org/wiki/Fortune_(Unix)). The source code of the BSD port is located here: (http://bxr.su/OpenBSD/games/fortune/).

PSFortune doesn't carry _all_ the fortunes stored in the upstream repository as there are quite a few of them. I simply wanted to take a break and stroll down memory lane in a PowerShell way.

## Installation
PSFortune can be installed from the PowerShell Gallery.

```powershell
Install-Module PSFortune
```

## Usage
PSFortune imposes carried fortunes to be in one of four categories:

- Sane
- Insane
- StarTrek
- Zippy

These aren't necessarily or strictly correlative with any attempt at categorization in the upstream repository. They're my own method for separating out the fortune groups.

Fortunes will be told with the `Get-Fortune` cmdlet. If no options are provided, you will get a random fortune from the Sane category:

```
PS *> Get-Fortune

If God is dead, who will save the Queen?

PS *> Get-Fortune

Just because everything is different doesn't mean anything has
changed.
                -- Irene Peter
```

Fortunes from a specific category can be obtained by using the `Category` option:

```
PS *> Get-Fortune -Category StarTrek

But it's real.  And if it's real it can be affected ...  we may not be
able to break it, but, I'll bet you credits to Navy Beans we can put a
dent in it.
                -- deSalle, "Catspaw", stardate 3018.2

PS *> Get-Fortune -Category StarTrek

"Can you imagine how life could be improved if we could do away with
jealousy, greed, hate ..."

"It can also be improved by eliminating love, tenderness, sentiment --
the other side of the coin"
                -- Dr. Roger Corby and Kirk, "What are Little Girls Made Of?",
                   stardate 2712.4
```

## Details for Programmers
Fortunes are stored in the various text files in the Private directory. As stated before, these are ported directly from the upstream repo.

The `Category` option is used to determine which fortune data file to query. The fortune data is populated into a string array which is then indexed for a random element using the `Get-Random` cmdlet.

Easy peasy.

## Caveat
Historically, fortune data _can_ be NSFW. Some BSD and Linux distributions have done work to sanitize the data over the years, and while I've done my best to do so to the extent that's feasible, I'm pretty sure I've missed some things. If in your use of PSFortune you stumble across a problematic fortune, be sure to notify me via the GitHub repository and I'll remove the fortune.
