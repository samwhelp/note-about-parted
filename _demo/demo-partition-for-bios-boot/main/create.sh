#!/usr/bin/env bash


source config.sh


echo
echo ":: create partition"
echo
sudo parted --script -- "${REF_TARGET_DEVICE}" \
	mktable gpt \
	mkpart primary 1M 2M \
	mkpart primary 2M '-1' \
	set 1 bios_grub on \
	print


echo
echo ":: lsblk \"${REF_TARGET_DEVICE}\""
echo
lsblk "${REF_TARGET_DEVICE}"
