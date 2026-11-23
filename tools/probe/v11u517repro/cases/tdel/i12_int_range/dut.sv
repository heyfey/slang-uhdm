module m #(parameter int W = 2) (output logic [7:0] o);
  typedef int s_t [W-1:0];
  s_t v;
  always_comb for (int i = 0; i < W; i++) v[i] = 1;
  assign o = 8'(v[0]);
endmodule
module top (output logic [7:0] o);
  m #(.W(4)) u (.o(o));
endmodule
