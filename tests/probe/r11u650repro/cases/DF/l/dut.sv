package pk;
  localparam logic [2:0] C = 2;
endpackage
module dut import pk::*; (output logic [7:0] w);
  logic [7:0] x [C];
  assign w = x[0];
endmodule
