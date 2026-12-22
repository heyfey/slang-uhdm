// § cloneBuiltinTsInstHomeTop782 (a chain: r imports q, q imports p)
package p;
  function automatic int f(int k);
    int d[$];
    d.push_back(k);
    return k;
  endfunction
endpackage
package q;
  import p::*;
endpackage
package r;
  import q::*;
endpackage
module top;
  import r::*;
endmodule
