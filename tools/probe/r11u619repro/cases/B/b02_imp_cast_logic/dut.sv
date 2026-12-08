package pk; parameter logic [2:0] W = 3'(3'h1); endpackage
module dut import pk::*; (output logic [7:0] o);
  assign o = W;
endmodule
