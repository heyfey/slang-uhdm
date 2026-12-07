interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endinterface
interface mid (types t);
  typedef t.s_t m_t;
endinterface
interface fi (mid m);
  typedef m.m_t r_t;
  r_t [1:0] f;
endinterface
module top;
  types t();
  mid m(t);
  fi u(m);
  assign u.f = 16'h1234;
endmodule
