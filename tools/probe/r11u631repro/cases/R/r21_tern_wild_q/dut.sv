package pk;
  localparam real Q = 0.25;
endpackage
module dut import pk::*; (output logic o);
  assign o = Q ? 1'b1 : 1'b0;
endmodule
