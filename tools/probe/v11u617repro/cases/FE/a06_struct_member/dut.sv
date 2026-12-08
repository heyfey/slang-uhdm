module top #(parameter int W = 5) (input logic [W-1:0] a, output logic z);
  struct packed { logic [W-1:0] m; logic f; } st;
  assign st = {a, 1'b0};
  always_comb begin z = 0; foreach (st.m[k]) z ^= st.m[k]; end
endmodule
