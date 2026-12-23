interface pat_if (input logic clk);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } in_t;
  typedef struct packed { in_t a; logic [7:0] b; } out_t;
  logic [3:0] p, q;
  logic [7:0] r;
  out_t named, positional, dflt, mixed;
  out_t arr [2];
  assign named = '{a: '{x: p, y: q}, b: r};
  assign positional = '{'{p, q}, r};
  assign dflt = '{default: '0};
  assign mixed = '{a: '{default: p}, b: {p, q}};
  assign arr[0] = '{a: '{x: q, y: p}, b: ~r};
  assign arr[1] = named;
  modport m (input named, positional, dflt, mixed, arr, output p, q, r);
endinterface
module ctl (input logic [3:0] p, q, input logic [7:0] r, output logic [15:0] o);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } in_t;
  typedef struct packed { in_t a; logic [7:0] b; } out_t;
  out_t named;
  assign named = '{a: '{x: p, y: q}, b: r};
  assign o = named;
endmodule
module use_m (pat_if.m i, input logic [7:0] d, output logic [15:0] o);
  assign i.p = d[3:0];
  assign i.q = d[7:4];
  assign i.r = d;
  assign o = i.named ^ i.positional ^ i.dflt ^ i.mixed ^ i.arr[0] ^ i.arr[1];
endmodule
module top (input logic clk, input logic [7:0] d, output logic [15:0] o0, o1, o2);
  pat_if f0 (.clk(clk));
  pat_if f1 (.clk(clk));
  use_m u0 (.i(f0), .d(d), .o(o0));
  use_m u1 (.i(f1), .d(~d), .o(o1));
  ctl c (.p(d[3:0]), .q(d[7:4]), .r(d), .o(o2));
endmodule
