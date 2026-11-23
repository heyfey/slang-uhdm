module m #(parameter int W = 2, parameter int R = 3) (output logic [7:0] o);
  typedef int unsigned s_t [R][W];
  s_t v;
  always_comb for (int r = 0; r < R; r++) for (int i = 0; i < W; i++) v[r][i] = r + i;
  assign o = 8'(v[0][1]);
endmodule
module top (output logic [7:0] o);
  m #(.W(4)) u (.o(o));
endmodule
