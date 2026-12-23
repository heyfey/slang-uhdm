package q; parameter int Q = 4; endpackage
package pk;
  parameter int P = q::Q + 1;
endpackage
module dut import pk::*; (input logic [7:0] a, output logic o);
  always_comb begin
    case (a)
      P: o = 1'b1;
      default: o = 1'b0;
    endcase
  end
endmodule
