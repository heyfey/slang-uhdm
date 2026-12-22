// § cloneBuiltinTsInstHomeTop782 (abstains: a logic vector local's typespec already reads the home's top view)
package p;
  function automatic int f(int k);
    logic [3:0] v;
    v = k[3:0];
    return v;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
