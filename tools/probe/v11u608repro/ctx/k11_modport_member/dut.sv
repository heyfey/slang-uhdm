interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endinterface
interface fi (types t);
  typedef t.s_t r_t;
  r_t [1:0] f;
  modport m (input f);
endinterface
module c(fi.m i, output logic [15:0] o); assign o = i.f; endmodule
module top(output logic [15:0] o); types t(); fi u(t); c x(.i(u), .o(o)); assign u.f = 16'h1234; endmodule
