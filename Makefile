build: ev3dev-archive-keyring.gpg

ev3dev-archive-keyring.gpg: ppa.lechnology.com.key
	gpg --dearmor --output $@ $^

install: build
	install -d $(DESTDIR)/usr/share/keyrings/
	install -m 644 ev3dev-archive-keyring.gpg $(DESTDIR)/usr/share/keyrings/

clean:
	rm -f ev3dev-archive-keyring.gpg

.PHONY: build install clean
