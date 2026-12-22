// v11u796 grid I: a generate-if/else importing
package up;
  typedef bit [3:0] f0_t;
  typedef f0_t ff_t;
  parameter ff_t PA = 1;
endpackage
module top #(parameter int S = 0);
  if (S) begin : a
    import up::*;
    logic [3:0] w = PA;
  end else begin : b
    import up::*;
    logic [3:0] w = PA;
  end
endmodule
