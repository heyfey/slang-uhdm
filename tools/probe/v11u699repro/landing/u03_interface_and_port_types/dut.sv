package p;
  typedef struct {
    struct { logic [3:0] x; logic y; } m[2];
    logic b;
  } t_t;
endpackage
interface bus_if;
  typedef struct {
    struct { logic [3:0] x; logic y; } im[2];
    logic v;
  } i_t;
  i_t s;
  p::t_t ps;
  modport src (output s, output ps);
  modport dst (input s, input ps);
endinterface
module prod (input logic [3:0] d, bus_if.src b, output p::t_t o);
  assign b.s.im[0].x = d;
  assign b.ps.m[1].x = ~d;
  assign o.m[0].x = d;
  assign o.b = d[0];
endmodule
module cons (bus_if.dst b, input p::t_t i, output logic [3:0] q);
  assign q = b.s.im[0].x ^ b.ps.m[1].x ^ i.m[0].x;
endmodule
module top (input logic [3:0] d, output logic [3:0] q);
  bus_if b ();
  p::t_t link;
  prod u0 (.d(d), .b(b), .o(link));
  cons u1 (.b(b), .i(link), .q(q));
endmodule
