interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } flit_t;
endinterface
interface fi #(parameter int CH = 2) (types t);
  typedef t.flit_t flit_t;
  flit_t [CH-1:0] f;
endinterface
module top;
  types t();
  fi #(.CH(1)) u[2](t);
  fi #(.CH(2)) w(t);
  assign u[0].f = 8'h1; assign u[1].f = 8'h2; assign w.f = 16'h3;
endmodule
