module dut (input logic [3:0] x, output logic [3:0] o);
  typedef enum logic [1:0] { A, B, C } e_t;
  typedef e_t [1:0] row_t [2];
  row_t v [2];
  assign v[0][0] = x;
  assign v[1][1] = x;
  assign o = v[0][0];
endmodule
