package p;
  typedef logic [7:0] byte_t;
  typedef struct packed { byte_t a; int b; } cfg_t;
  localparam cfg_t D = '{a: 1, b: 2};
  localparam cfg_t C = '{a: D.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
