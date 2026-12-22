// § cloneBuiltinTsInstHomeTop782 (pair side: the same class method, no importing package, no copy)
package p;
  class c;
    extern function int m(int k);
  endclass
  function int c::m(int k);
    int d[$];
    d.push_back(k);
    return d[0];
  endfunction
endpackage
module top;
  import p::*;
endmodule
