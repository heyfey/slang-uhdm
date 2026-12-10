typedef enum logic [2:0] { A = 0, B, C } e_t;
module dut (input logic [7:0] r_i [C], output logic [7:0] w);
  assign w = r_i[0];
endmodule
