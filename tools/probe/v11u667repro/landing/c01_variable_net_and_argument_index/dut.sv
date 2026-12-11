typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
interface ifa;
  s_t arr [4];
  logic [1:0] idx;
endinterface
module ch(ifa p, input logic [1:0] s, input wire [1:0] n, output logic [3:0] o, output logic [3:0] q, output logic [3:0] r);
  function automatic logic [3:0] f(input logic [1:0] k);
    return p.arr[k].a;
  endfunction
  always_comb o = p.arr[s].a;
  assign q = p.arr[n].b;
  assign r = f(s);
endmodule
module top(input logic [1:0] s, output logic [3:0] o, output logic [3:0] q, output logic [3:0] r);
  ifa u ();
  ch c (.p(u), .s(s), .n(s), .o(o), .q(q), .r(r));
endmodule
