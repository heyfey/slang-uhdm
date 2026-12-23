interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } flit_t;
endinterface
interface fi (types t);
  typedef t.flit_t my_t;
  my_t f;
endinterface
module top;
  types t();
  fi u(t);
  fi v(t);
  assign u.f = 8'h12; assign v.f = u.f;
endmodule
