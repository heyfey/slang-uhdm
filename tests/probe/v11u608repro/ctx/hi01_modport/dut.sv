interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endinterface
interface fi (types t);
  typedef t.s_t r_t;
  r_t [1:0] f;
  modport mp(input f);
endinterface
module top;
  types t();
  fi u(t);
  assign u.f = 16'h1234;
endmodule
