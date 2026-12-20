#!/usr/bin/env bash


source config.sh


echo
echo ":: sudo mkfs.fat -F 32 -n \"Data\" \"${REF_TARGET_DEVICE}1\""
echo
sudo mkfs.fat -F 32 -n "Data" "${REF_TARGET_DEVICE}1"


echo
echo ":: lsblk \"${REF_TARGET_DEVICE}\""
echo
lsblk "${REF_TARGET_DEVICE}"


echo
echo ":: sudo blkid \"${REF_TARGET_DEVICE}\""
echo
sudo blkid "${REF_TARGET_DEVICE}"


echo
echo ":: sudo blkid \"${REF_TARGET_DEVICE}1\""
echo
sudo blkid "${REF_TARGET_DEVICE}1"
