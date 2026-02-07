#!/bin/bash

iw dev | awk '
/Interface/ {iface=$2}
/type monitor/ {print iface}
' | head -n 1
