module sub; logic [3:0] fa; endmodule
module top(input logic [3:0] wv, output logic o);
  sub us [2] ();
  always_comb us[1].fa[3:0] = wv;
  assign o = 1'b0;
endmodule
