package pk;
  parameter logic [7:0] P = 8'd3 + 8'd4;
endpackage
module dut  (input logic [7:0] a, output logic o);
  import pk::*;
  always_comb begin
    case (a)
      P: o = 1'b1;
      default: o = 1'b0;
    endcase
  end
endmodule
