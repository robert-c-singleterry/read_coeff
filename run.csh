#!/bin/csh
#
echo "Running test"
fpm test  -- build/dependencies/sato_coeff_data/ >& out.log
foreach file ( `ls -1 Out` )
    echo "Differences for $file"
    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $file Out/$file
    echo "End Differences"
    rm $file
    echo
end
