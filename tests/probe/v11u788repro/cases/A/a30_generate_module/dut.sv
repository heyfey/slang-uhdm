// § hierBaseKeepsOwnFormal788
// the importing chain used from a module instantiated three times in a generate loop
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
endpackage
module leaf;
  import b::*;
  logic [3:0] w;
  assign w = 4'd3;
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    leaf u();
  end
endmodule
