// § cloneBuiltinTsInstHomeTop782 (a logic [3:0] queue element)
package p;
  function automatic int f(int k);
    logic [3:0] d[$];
    return d.size() + k;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
