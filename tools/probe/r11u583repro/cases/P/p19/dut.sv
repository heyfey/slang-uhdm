typedef struct packed { int a; int b; } cfg_t;
module sub #(parameter cfg_t D = '{a: 1, b: 2}) (output int o);
  localparam cfg_t C = '{a: D.a, b: 3};
  assign o = C.b;
endmodule
module top (output int o);
  sub #(.D('{a: 4, b: 5})) u (.o);
endmodule
