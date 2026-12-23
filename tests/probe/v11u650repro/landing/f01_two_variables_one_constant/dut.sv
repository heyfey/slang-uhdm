package pk;
  typedef enum logic [2:0] { A = 0, B, C } e_t;
endpackage
module dut import pk::*; (output logic [7:0] w);
  logic [7:0] x [C];
  logic [7:0] y [C];
  assign w = x[0] ^ y[0];
endmodule
