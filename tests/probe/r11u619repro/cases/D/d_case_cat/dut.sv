package pk; parameter logic [31:0] P = {12'b0, 13'b0, 7'h73}; endpackage
module dut import pk::*; (input logic [31:0] a, output logic o);
  always_comb begin
    case (a)
      P: o = 1'b1;
      default: o = 1'b0;
    endcase
  end
endmodule
