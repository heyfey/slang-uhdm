package pk;
  typedef enum logic [2:0] { A = 0, B, C } e_t;
endpackage
module dut import pk::*; (output logic [7:0] w);
  logic [7:0] x [C][B];
  assign w = x[0][0];
endmodule
