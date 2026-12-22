// § cloneBuiltinTsInstHomeTop782 (pair side: a scalar shortint local is already at the top view, the law is silent)
package p;
  function automatic int f(int k);
    shortint v;
    return k;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
