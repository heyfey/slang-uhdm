package p;
  typedef struct packed { logic [7:0] a; logic [3:0] b; } cfg_t;
  localparam cfg_t D = '{a: 1, b: 2};
  localparam cfg_t C = '{a: D.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
