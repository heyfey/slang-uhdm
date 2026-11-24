typedef enum logic [2:0] { K0 = 3'd1, K1 = 3'd6 } k_e;
module top(input logic [2:0] d, output logic [5:0] o);
  k_e [0:1] a [1:2];
  assign a[1] = {K0, K1};
  assign a[2] = {k_e'(d), K0};
  assign o = a[2] ^ a[1];
endmodule
