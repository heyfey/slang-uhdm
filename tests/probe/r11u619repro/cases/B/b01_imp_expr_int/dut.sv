package pk; localparam int W = 2 + 1; endpackage
module dut import pk::*; (output logic [7:0] o);
  assign o = W;
endmodule
