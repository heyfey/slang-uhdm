// v11u796 grid A: vars of the type in a generate-for, bit
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
endpackage
module top;
  import up::*;
  for (genvar i = 0; i < 3; i++) begin : g
    ff_t x;
  end
endmodule
