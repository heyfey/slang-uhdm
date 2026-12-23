package pk; localparam int W = 3; endpackage
module dut import pk::*; (output logic [7:0] o);
  localparam int L = W * 2;
  assign o = L;
endmodule
