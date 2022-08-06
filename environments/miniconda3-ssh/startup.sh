#!/bin/sh
/usr/sbin/sshd -D & jupyter lab --ip=0.0.0.0 --no-browser --allow-root