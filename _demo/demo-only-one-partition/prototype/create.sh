#!/usr/bin/env bash


function demo_create_001 () {

	sudo parted --script -- "/dev/sdc" \
		mktable gpt \
		mkpart primary 1M '-1' \
		print

}


function demo_create_002 () {

	sudo parted --script -- "/dev/sdc" \
		mktable gpt \
		mkpart primary 1M '100%' \
		print

}


function demo_create_003 () {

	sudo parted --script -- "/dev/sdc" \
		mktable gpt \
		mkpart primary '0%' '100%' \
		print

}




function __main__ () {

	demo_create_001
	#demo_create_002
	#demo_create_003

}

__main__
