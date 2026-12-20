#!/usr/bin/env bash


sudo parted --script -- "/dev/sdc" \
	mktable gpt \
	mkpart primary 1M 2M \
	mkpart primary 2M '-1' \
	set 1 bios_grub on \
	print
