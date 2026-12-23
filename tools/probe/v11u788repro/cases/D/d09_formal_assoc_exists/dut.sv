// § hierCallArgProviderDef788
// the base a FORMAL associative array, the argument another formal: `t.exists(id)`
package up;
  typedef int tbl_t[string];
  function automatic bit h(tbl_t t, string id);
    return t.exists(id);
  endfunction
endpackage
package a;
  import up::*;
endpackage
package b;
  import a::*;
endpackage
module top;
  import b::*;
endmodule
