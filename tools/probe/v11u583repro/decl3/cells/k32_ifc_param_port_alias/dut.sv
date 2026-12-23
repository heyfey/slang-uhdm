package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef cfg_t alias_t;
endpackage
interface ifc #(parameter p::alias_t D = '{a: 1, b: 2}) (output int o);
  localparam p::cfg_t C = '{a: D.a, b: 3};
  assign o = C.b;
endinterface
module top (output int o);
  ifc i (.o(o));
endmodule
