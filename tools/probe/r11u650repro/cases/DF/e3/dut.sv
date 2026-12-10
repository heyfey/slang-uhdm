package pk;
  typedef enum int unsigned { A = 0, B, C } e_t;
endpackage
module dut import pk::*; (output logic [7:0] w);
  logic [7:0] x [C];
  assign w = x[0];
endmodule
