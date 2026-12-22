// v11u796 grid I: a generate block's import
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module top;
  if (1) begin : g
    import up::*;
    logic [3:0] w;
    assign w = PA;
  end
endmodule
