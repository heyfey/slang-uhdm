package pk;
  typedef enum logic [2:0] { A = 0, B, C } e_t;
endpackage
module dut import pk::*; #(parameter int N = 2) (input logic [7:0] r_i [C], input logic [7:0] s_i [N], output logic [7:0] w);
  assign w = r_i[0] ^ s_i[0];
endmodule
