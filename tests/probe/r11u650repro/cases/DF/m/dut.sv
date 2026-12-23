module dut (input logic [7:0] r_i [2], output logic [7:0] w);
  typedef enum logic [2:0] { A = 0, B, C } e_t;
  logic [7:0] x [C];
  assign w = r_i[0] ^ x[0];
endmodule
