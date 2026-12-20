#!/usr/bin/env bash


source config.sh


echo
echo ":: sudo wipefs -a \"${REF_TARGET_DEVICE}\""
echo
sudo wipefs -a "${REF_TARGET_DEVICE}"


echo
echo ":: lsblk \"${REF_TARGET_DEVICE}\""
echo
lsblk "${REF_TARGET_DEVICE}"
