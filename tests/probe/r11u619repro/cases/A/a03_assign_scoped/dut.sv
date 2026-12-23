package pk; localparam int W = 3; endpackage
module dut (input logic [7:0] a, output logic [7:0] o);
  assign o = a + pk::W;
endmodule
