// § hierBaseKeepsOwnFormal788
// a diamond: b imports a1 and a2, both import up
package up;
  function automatic int h(input string s);
    s = "ab";
    return s.len();
  endfunction
endpackage
package a1;
  import up::*;
endpackage
package a2;
  import up::*;
endpackage
package b;
  import a1::*;
  import a2::*;
endpackage
module top;
  import b::*;
endmodule
