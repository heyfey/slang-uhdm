// § hierBaseKeepsOwnFormal788
// the function's own name (its return variable) as the base: `h.len()`
package up;
  function automatic string h(input string s);
    h = s;
    if (h.len() > 1) h = "z";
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
