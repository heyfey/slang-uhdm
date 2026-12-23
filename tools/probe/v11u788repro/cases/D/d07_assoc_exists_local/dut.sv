// § hierBaseKeepsOwnFormal788
// pass 476's shape `tbl.exists(id)`: the base a PACKAGE associative array, the argument a formal
package up;
  int tbl[string];
  function automatic bit h(string id);
    return tbl.exists(id);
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
