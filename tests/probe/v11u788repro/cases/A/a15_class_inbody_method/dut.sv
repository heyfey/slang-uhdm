// § hierBaseKeepsOwnFormal788
// a class method written in the body: `s.len()` over its formal, `nm.len()` over a property
package up;
  class K;
    string nm;
    function int m(string s);
      return s.len() + nm.len();
    endfunction
  endclass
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
