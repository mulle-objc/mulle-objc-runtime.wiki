#! /bin/sh

for i in *.md
do
   extensionless="`basename "${i}" .md`"

   title="`basename -- "${extensionless}" | tr '-' ' '`"
   echo  "* [${title}]($extensionless)"
done
