// v11u796 grid I: a generate-for with three iterations importing
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    import up::*;
    logic [3:0] w;
    assign w = PA + i;
  end
endmodule
