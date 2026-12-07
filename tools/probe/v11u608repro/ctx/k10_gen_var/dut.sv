interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endinterface
interface fi (types t);
  typedef t.s_t r_t;
  for (genvar i = 0; i < 2; i++) begin : g
    r_t [1:0] f;
  end
endinterface
module top; types t(); fi u(t); assign u.g[0].f = 16'h1234; endmodule
