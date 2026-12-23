#!/bin/bash
# ovrhs <dump>: the overridden param_assign Rhs summary of the elaborated instance
awk '/vpiOverriden:1/{f=1;s="";next} f&&/vpiLhs:/{print s; f=0} f&&/(\\_[a-z_]+: |vpiSize|INT:|UINT:|HEX:|BIN:|DEC:|OCT:|vpiConstType|vpiDecompile|_typespec: )/{gsub(/^ +/,""); gsub(/, endln:[0-9:]+/,""); s=s" "$0}' "$1"
