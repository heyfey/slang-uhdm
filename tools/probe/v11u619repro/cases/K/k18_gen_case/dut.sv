package pk;
  parameter logic [7:0] P = 8'd3 + 8'd4;
endpackage
module dut import pk::*; (input logic [7:0] a, output logic o);
  localparam logic [7:0] S = 8'd7;
  case (S)
    P: begin : g1 assign o = a[0]; end
    default: begin : g2 assign o = a[1]; end
  endcase
endmodule
