typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
interface ifa;
  s_t arr [4];
  logic [1:0] idx;
endinterface
module leaf(ifa p, input logic [1:0] s, output logic [3:0] o);
  assign o = p.arr[s].a;
endmodule
module mid(ifa p, input logic [1:0] s, output logic [3:0] o);
  leaf l (.p(p), .s(s), .o(o));
endmodule
module top(input logic [1:0] s, output logic [3:0] o, output logic [3:0] q, output logic [3:0] r);
  ifa u ();
  leaf c0 (.p(u), .s(s), .o(o));
  leaf c1 (.p(u), .s(~s), .o(q));
  mid m (.p(u), .s(s), .o(r));
endmodule
