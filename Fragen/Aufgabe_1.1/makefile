.PHONY: clear

ip:
	touch ip
	hostname -I > ip

host: 
	touch host
	hostname > host

adress: ip host
	touch address
	paste -d "@" host ip > address

clear: ip host adress
	rm ip
	rm host
	rm address