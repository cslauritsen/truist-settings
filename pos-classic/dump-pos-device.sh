#!/bin/bash

set -e 

d=$(mktemp -d)
cat <<'%' > $d/pos-device-dump.p
/*========================================================================================================
     Program: dump-pos-device.p
        Date: 05.01.2026
      Author:
 Description: Dump all pos-device records to stdout.
==========================================================================================================*/

def var i as integer no-undo.

output to "/dev/stdout".

for each pos-device no-lock:
    put unformatted
        "term-nbr="          string(pos-device.term-nbr,          ">>>>9")
        " term-ctl-nbr="     string(pos-device.term-ctl-nbr,      ">>>>>>>>9")
        " tran-nbr="         string(pos-device.tran-nbr,          "9999")
        " tran-actv="        string(pos-device.tran-actv,         "Y/N")
        " clse-stat="        string(pos-device.clse-stat,         "9")
        " trng="             string(pos-device.trng,              "Y/N")
        " form-nbr="         string(pos-device.form-nbr,          ">>>>9")
        " suppress-sz="      string(pos-device.suppress-sz,       "Y/N")
        " prnt-thanx="       string(pos-device.prnt-thanx,        "Y/N")
        " jrnl-only="        string(pos-device.jrnl-only,         "Y/N")
        " rcvr-flag="        string(pos-device.rcvr-flag,         "Y/N")
        " skip-slip="        string(pos-device.skip-slip,         "yes/no")
        " save-ppr="         string(pos-device.save-ppr,          ">>>>>>>>9")
        " oper-fnd="         string(pos-device.oper-fnd,          "->>>>9.99")
        " trgt-fnd="         string(pos-device.trgt-fnd,          "->>>>9.99")
        " ret-term-nbr="     string(pos-device.ret-term-nbr,      ">>>>9")
        " ret-term-ctl-nbr=" string(pos-device.ret-term-ctl-nbr,  ">>>>>>>>9")
        " dt="               string(pos-device.dt,                "99/99/99")
        " pole-dt="          string(pos-device.pole-dt,           "99/99/99")
        " slip-tty="         pos-device.slip-tty
        " jrnl-addr="        pos-device.jrnl-addr
        " mac-id="           pos-device.mac-id
        skip.

    /* extent fields */
    do i = 1 to 30:
        put unformatted
            " tran-cnt[" string(i) "]=" string(pos-device.tran-cnt[i], ">>9")
            skip.
    end.
    do i = 1 to 40:
        put unformatted
            " media-cnt[" string(i) "]=" string(pos-device.media-cnt[i], "->>>>>>9")
            " accm["      string(i) "]=" string(pos-device.accm[i],      "->>>>>>9.99")
            skip.
    end.
end.

output close.
%

pushd /fiscal
TERM=xterm mpro -db swstore -b -p $d/pos-device-dump.p

