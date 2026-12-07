interface types #(parameter int W = 4);
  typedef struct packed { logic [W-1:0] a; logic [W-1:0] b; } s_t;
endinterface
interface fi (types t);
  typedef t.s_t r_t;
  r_t [1:0] f;
endinterface
module top;
  types #(4) t();
  fi u(t);
  assign u.f = 16'h1234;
endmodule
