// v11u796 grid I: a module instantiated in a generate-for
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module m1;
  import up::*;
  logic [3:0] w;
  assign w = PA;
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    m1 u ();
  end
endmodule
