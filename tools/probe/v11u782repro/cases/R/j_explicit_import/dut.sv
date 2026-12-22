// § cloneBuiltinTsInstHomeTop782 (residue, a gap: an EXPLICIT import copy; golden gives each reference its own int_typespec at p's top view there too, the law's population is the wildcard clones)
package p;
  function automatic int f(int k);
    int d[$];
    d.push_back(k);
    return k;
  endfunction
endpackage
package q;
  import p::f;
endpackage
module top;
  import q::*;
endmodule
