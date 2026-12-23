package pk; localparam int W = 3; endpackage
module dut import pk::*; (input logic [7:0] a, output logic [7:0] o);
  assign o = a + W;
endmodule
