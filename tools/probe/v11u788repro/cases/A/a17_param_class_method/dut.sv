// § hierBaseKeepsOwnFormal788
// a method of a parameterized class, specialized in the importer's chain (exported)
package up;
  class K #(int W = 2);
    function int m(string s);
      return s.len() + W;
    endfunction
  endclass
endpackage
package a;
  import up::*;
  export up::K;
endpackage
package b;
  import a::*;
  typedef K#(3) k3_t;
endpackage
module top;
  import b::*;
endmodule
