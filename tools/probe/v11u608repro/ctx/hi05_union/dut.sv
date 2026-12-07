interface types;
  typedef union packed { logic [7:0] a; logic [7:0] b; } s_t;
endinterface
interface fi (types t);
  typedef t.s_t r_t;
  r_t [1:0] f;
endinterface
module top;
  types t();
  fi u(t);
  assign u.f = 16'h1234;
endmodule
