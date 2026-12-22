// § cloneBuiltinTsInstHomeTop782 (residue: an anonymous packed struct local, not a built-in typespec; golden writes a logic_var, the base's first divergence)
package p;
  function automatic int f(int k);
    struct packed { logic [3:0] a; int b; } v;
    return k;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
