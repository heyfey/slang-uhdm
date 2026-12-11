typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
typedef struct { s_t sub [2]; logic f; } o_t;
interface ifn;
  o_t arr [4];
endinterface
module ch(ifn p, input logic [1:0] s, input logic t, input logic [3:0] d, output logic [3:0] o);
  always_comb o = p.arr[s].sub[t].a;
  always_comb p.arr[s].sub[t].b = d;
endmodule
module top(input logic [1:0] s, input logic t, input logic [3:0] d, output logic [3:0] o);
  ifn u ();
  ch c (.p(u), .s(s), .t(t), .d(d), .o(o));
endmodule
