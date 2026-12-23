// § hierBaseKeepsOwnFormal788
// the base of `d.size()` is a dynamic-array formal
package up;
  function automatic int h(int d[]);
    return d.size();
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
