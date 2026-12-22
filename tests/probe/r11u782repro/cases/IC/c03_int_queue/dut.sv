// § cloneBuiltinTsInstHomeTop782 (a package function's int queue local, the package imported by another package)
package p;
  function automatic int f(int k);
    int d[$];
    d.push_back(k);
    return d[0];
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
