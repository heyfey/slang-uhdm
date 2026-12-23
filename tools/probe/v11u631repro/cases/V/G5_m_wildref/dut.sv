package pk;
  localparam real P = 1.0000001;
endpackage
module dut import pk::*; (input logic i, output logic o);
  localparam real Q = P;
  assign o = Q ? 1'b1 : 1'b0;
endmodule
