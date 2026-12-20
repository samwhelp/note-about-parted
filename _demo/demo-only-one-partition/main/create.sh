#!/usr/bin/env bash


source config.sh


echo
echo ":: create partition"
echo
sudo parted --script -- "${REF_TARGET_DEVICE}" \
	mktable gpt \
	mkpart primary 1M '-1' \
	print


echo
echo ":: lsblk \"${REF_TARGET_DEVICE}\""
echo
lsblk "${REF_TARGET_DEVICE}"
