// § hierBaseKeepsOwnFormal788
// pair of a00: b imports a FIRST and up directly AFTER it (pass 774's landing cell's order)
package up;
  function automatic int h(input string s);
    s = "ab";
    return s.len();
  endfunction
endpackage
package a;
  import up::*;
endpackage
package b;
  import a::*;
  import up::*;
endpackage
module top;
  import b::*;
endmodule
