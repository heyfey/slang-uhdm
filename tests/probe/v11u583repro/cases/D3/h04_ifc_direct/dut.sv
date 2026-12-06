interface ifc (output int o);
  typedef struct packed { int a; int b; } cfg_t;
  localparam cfg_t D = '{a: 1, b: 2};
  localparam cfg_t C = '{a: D.a, b: 3};
  assign o = C.b;
endinterface
module top (output int o);
  ifc i (.o(o));
endmodule
