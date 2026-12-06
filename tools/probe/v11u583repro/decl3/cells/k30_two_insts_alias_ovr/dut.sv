package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef cfg_t alias_t;
endpackage
module m #(parameter p::alias_t D = '{a: 1, b: 2},
           parameter p::cfg_t C = '{a: D.a, b: 3}) (output int o);
  assign o = C.b;
endmodule
module top (output int o);
  int o2;
  m u (.o(o));
  m #(.D('{a: 7, b: 8})) v (.o(o2));
endmodule
