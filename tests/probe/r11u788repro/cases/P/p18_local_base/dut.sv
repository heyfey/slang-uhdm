// § hierBaseKeepsOwnFormal788
// boundary: a body local as the base, beside a formal
package up;
  function automatic int h(int k);
    string s;
    s = "ab";
    return s.len() + k;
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
