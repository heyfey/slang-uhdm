package uq;
  typedef struct { int unsigned a1; int unsigned a2; } u_t;
endpackage
module kid #(parameter uq::u_t UC = '{a1: 3, a2: 8}) (output int o);
  localparam int W = UC.a2 - 1;
  assign o = W;
endmodule
module top(output int o); kid u(.o(o)); endmodule
