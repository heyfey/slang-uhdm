interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } flit_t;
endinterface
interface fi (types t);
  typedef t.flit_t flit_t;
  flit_t f;
endinterface
module mid (types t);
  fi u(t);
  fi w(t);
  assign u.f = 8'h1; assign w.f = u.f;
endmodule
module top;
  types t();
  mid m1(t);
  mid m2(t);
endmodule
