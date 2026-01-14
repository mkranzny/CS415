# A few preliminaries {#sec:prelim}


## What I expect you to be able to do

-   You will write code\...
    -   Many questions on homework assignments will ask you to write
        small programs in C or C++
    -   There will be four to six programming projects requiring you to
        write medium to large programs in C or C++
    -   You will be writing system-level code on a production OS
        -   So be ready for a certain level of pain

## Data Structures

-   This class requires CS372 as a pre-requisite
    -   You need to be comfortable working with linked lists: Singly
        linked, doubly linked, and circularly linked lists
    -   You need to understand how trees work
        -   What is a binary search tree?
        -   What is the worst-case performance of searching such trees?
        -   How does one insert or delete an item from a tree?
        -   What is meant by an in-order, pre-order, and post-order
            traversal of a tree
    -   Hashes and bitmaps

## Development Environment

-   Programming projects in this class require you to have access to a
    UNIX development environment
    -   Linux (Debian, Ubuntu, or one of the remixes of those
        distribution)
    -   macOS
-   Development environment: GCC C/C++
    -   IDE: Eclipse, IntelliJ
    -   Programming editors: Vi, Emacs

If you are user of Microsoft Windows and have the most recent version of
Windows 10 or Windows 11 on your computer, then you can very simply
download the Ubuntu application from the Microsoft Store (NOTE: you must
be running the Fall 2020 Creators Update or later of Windows 10). This
will install an application that allows you to run a command-line
version of Ubuntu as a hosted sub-system on Windows 10.

As macOS is a derivative of FreeBSD, users of that operating system will
be able to do assignments for this class with minimal additional
software. It is strongly recommended to install the Homebrew open source
package manager (<http://brewsh>).

# A diversion: some history {#sec:history}

## Major Achievements

-   Operating systems are among the most complex pieces of software ever
    developed
    -   Major advances include
        -   Processes
        -   Memory management
        -   Information protection and security
        -   Scheduling and resource management
        -   System structure

Operating systems are among the most complex pieces of software ever
developed. This reflects the challenge of trying to meet the difficult
and in some cases competing objectives of convenience, efficiency, and
ability to evolve.

Each advance is characterized by principles, or abstractions, developed
to meet difficult practical problems. Taken together, these five areas
span many of the key design and implementation issues of modern
operating systems.

## A Timeline of Operating Systems History

![image](images/oshistory.png)

Modern operating systems can trace to their lineage to one of four
progenitors: the IBM System 360/370 mainframe operating system, the DEC
PDP11 and VAX operating systems, and perhaps most importantly, the AT&T
UNIX operating system.

In the Apple world, all of their operating systems derive from the
NeXTStep operating system. NextSTEP was build from a mix of AT&T UNIX
System V and the FreeBSD operating system.


### A diversion: history of Windows

![image](images/winhistory.png)

Windows started out as an add-on the MS-DOS command-line based operating
system. This culminated with the Windows 9x operating systems. By this
time, 32-bit processors were becoming the norm and the ancient (by
computing standards) internals of MS-DOS were becoming a bottleneck for
Microsoft.

At about the same time, DEC was starting to shutdown development on the
VAX-11 hardware and operating system. So, our friends at Microsoft hired
Dave Cutler, DEC's primary operating system architect, and a good chunk
of the VAX development team to develop a replacement operating system.
This was the Windows NT product, which lead to Windows 2000, Windows XP,
Windows 7, Windows 8, Windows 10, and Windows 11. But the core of the
Windows operating system remains the Windows NT kernel, with much
enhancement.

# What Do Operating Systems Do?


## The User's View of the Operating System

::: columns

![image](images/opdo.png)

:::columnbreak
:::

-   Hardware: the CPU, memory, I/O devices
-   Application programs: word processors, spreadsheets, web browsers,
    compilers (?????!!!!!!)
:::

## Operating System Structure {#sec:stucture}

### Simple Structure

::: columns
- Early mainframe systems and early PC operating system such as CP/M,
  MS-DOS, and classic MacOS operated under the *monitor* principle 
-   Written to provide the most functionality in the least space and
    with minimal resource use
    -   Not divided into modules
    -   The early PC operating system did not have well separated
        interfaces and levels of functionality
:::columnbreak
:::

![image](images/simple.png){ width=50% height=50%}

:::

In the beginning, there was no concept of an "operating system" on the
mainframe machines in the early computing era. The only services
provided were enough to load your program from some backing storage into
the machine and said program had complete control of the machine.
Vestiges of this era remain in early programming languages such as COBOL
and FORTRAN. These languages contain constructs that we commonly
associate with the OS (for example, consider the more obscure parts of
the `DATA DIVISION` in a COBOL program).

Two decades later, the first personal computers operated in the same
fashion. Early operating systems such as CP/M on the 8080
processor-based computers, AppleDOS on the Apple II computer, and other
machines of these era were built on the monitor principle.

### MULTICS and Unix

-   The MULTICS mainframe operating system (mid-1960s) was one of first
    mainframe OSes to apply the *multi-layer bean dip pattern*
    -   Two separate parts: system programs and an OS kernel
    -   **Kernel**: Everything below the system call interface and above
        the the physical hardware
    -   The kernel provides services such as file system control, CPU
        scheduling, memory management, and other OS functions

The MULTICS operating system introduced many novel ideas that are found
in modern operating systems. It was the first OS to introduce the
concept of a single-level store for data acccess, making no distinction
between files and process memory. It was the first commercial operating
system to introduce the concept of an operating system kernel, which
provides services to user processes while securing access to those
services by defining administrative privileges.

### Classic Unix System Structure

Beyond simple but not fully layered

![](images/unixstruct.png){ width=50% height=50%}

## Microkernel System Structure

-   Move as much functionality as possible from the kernel to user space
-   Communication takes place between user modules using *message
    passing*

![](images/microkernel.png){ width=50% height=50%}

::: columns
- Benefits:
  -   Easier to extend a microkernel
  -   Easier to port the OS to new machines
  -   More reliable and secure
  
:::columnbreak
:::

- Detriments:
  -   Performance overhead of message passing
:::

## Modules and Device Drivers

-   Most OSes implement *loadable kernel modules*
    -   Uses an object-oriented approach
    -   Each core component is separate
    -   Each talks to others over known interface
    -   Each is loadable as needed within the kernel
-   Similar to layers but more flexible, used in Linux, FreeBSD, MacOS,
    Solaris, etc.
-   Increased security being added to modern operating systems to help
    prevent rootkit installs and other malware

This is an area of change in modern operating systems. For security
reasons, modern operating systems are requiring kernel extensions of
this sort to be cryptographically signed. You see evidence of this when
OSes like Windows and macOS display administrative dialog boxes telling
you need greater privileges to install a device driver or other kext.

## Hybrid Systems

-   Modern operating systems actually not one pure model
    -   Hybrid approach for performance, security, and usability needs
    -   Linux, FreeBSD, Solaris kernels live in kernel address space
        with modules for dynamic loading of functionality
    -   Windows is mostly monolithic, with microkernel model for
        different subsystem *personalities*
-   Apple macOS is hybrid, layered environment with the Aqua UI and
    Cocoa programming environment
    -   With a kernel composed of the Mach micorkernel with FreeBSD
        system calls, an OO-based model for devices and kernel modules

### MacOS Hybrid Structure

![](images/macosstruct.png){ width=50% height=50% }


# Policy vs. Mechanism

-   **Important principle**: Separation of policy and mechanism
    -   **Policy**: *What* will be done?
    -   **Mechanism**: *How* to do it?
-   Policies specify what will be done, mechanisms determine how to do
    what needs to be done
