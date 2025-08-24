for i in *.ARW; do echo -n "$i: " ; exiftool $i | grep "^Exposure Time" ; done
