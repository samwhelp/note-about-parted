

# demo-partition-for-bios-boot




## Usage

* [Remove](#remove)
* [Create](#create)




## Remove

run

``` sh
./remove.sh
```

show

```
:: sudo wipefs -a "/dev/sdc"

/dev/sdc: 8 bytes were erased at offset 0x00000200 (gpt): 45 46 49 20 50 41 52 54
/dev/sdc: 8 bytes were erased at offset 0x1cde000000 (gpt): 45 46 49 20 50 41 52 54
/dev/sdc: 2 bytes were erased at offset 0x000001fe (PMBR): 55 aa
/dev/sdc: calling ioctl to re-read partition table: Success

:: lsblk "/dev/sdc"

NAME MAJ:MIN RM   SIZE RO TYPE MOUNTPOINTS
sdc    8:16   1 115.5G  0 disk
```




## Create

run

``` sh
./create.sh
```

show

```
:: create partition

Model: Kingston DataTraveler 3.0 (scsi)
Disk /dev/sdc: 124GB
Sector size (logical/physical): 512B/512B
Partition Table: gpt
Disk Flags:

Number  Start   End     Size    File system  Name     Flags
 1      1049kB  2097kB  1049kB               primary  bios_grub
 2      2097kB  124GB   124GB                primary


:: lsblk "/dev/sdc"

NAME   MAJ:MIN RM   SIZE RO TYPE MOUNTPOINTS
sdc      8:16   1 115.5G  0 disk
├─sdc1   8:17   1     1M  0 part
└─sdc2   8:18   1 115.5G  0 part
```
