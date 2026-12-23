// § hierBaseKeepsOwnFormal788
// pair of a00: a exports what it imports (`export up::*;`)
package up;
  function automatic int h(input string s);
    s = "ab";
    return s.len();
  endfunction
endpackage
package a;
  import up::*;
  export up::*;
endpackage
package b;
  import a::*;
endpackage
module top;
  import b::*;
endmodule
