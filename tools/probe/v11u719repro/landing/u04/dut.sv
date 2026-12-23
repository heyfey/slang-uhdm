package p;
  typedef logic [7:0] data_t;
endpackage
module leaf #(parameter int W = 2) (
  input  p::data_t [W-1:0] di,
  output p::data_t [W-1:0] dq,
  input  p::data_t [1:0] fixed_i,
  output p::data_t [1:0] fixed_o
);
  assign dq = di;
  assign fixed_o = fixed_i;
endmodule
module mid (
  input  p::data_t [1:0] a,
  output p::data_t [1:0] b,
  input  p::data_t [3:0] c,
  output p::data_t [3:0] d
);
  p::data_t [1:0] t0, t1;
  leaf l0 (.di(a), .dq(b), .fixed_i(a), .fixed_o(t0));
  leaf #(.W(4)) l1 (.di(c), .dq(d), .fixed_i(t0), .fixed_o(t1));
endmodule
module top (
  input  p::data_t [1:0] a,
  output p::data_t [1:0] b0, b1,
  input  p::data_t [3:0] c,
  output p::data_t [3:0] d0, d1
);
  for (genvar k = 0; k < 1; k++) begin : g
    mid m (.a(a), .b(b0), .c(c), .d(d0));
  end
  mid m1 (.a(a), .b(b1), .c(c), .d(d1));
endmodule
