package pk;
  parameter logic [7:0] P = 8'd3 + 8'd4;
endpackage
module dut import pk::*; (input logic [7:0] a, output logic o);
  always_comb begin
    case (P)
      8'd7: o = a[0];
      default: o = 1'b0;
    endcase
  end
endmodule
