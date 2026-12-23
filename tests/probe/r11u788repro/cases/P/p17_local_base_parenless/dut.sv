// § hierBaseKeepsOwnFormal788
// boundary: a paren-less function's local as the base still binds the
// provider's (pass 476's `p_.get_randstate()`)
package up;
  function automatic int h;
    string s;
    s = "ab";
    return s.len();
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
