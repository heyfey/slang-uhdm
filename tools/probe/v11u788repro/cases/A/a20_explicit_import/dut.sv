// § hierBaseKeepsOwnFormal788
// pair of a00: a imports up's h EXPLICITLY
package up;
  function automatic int h(input string s);
    s = "ab";
    return s.len();
  endfunction
endpackage
package a;
  import up::h;
endpackage
package b;
  import a::*;
endpackage
module top;
  import b::*;
endmodule
