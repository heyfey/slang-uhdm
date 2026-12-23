interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } flit_t;
endinterface
interface fa (types t);
  typedef t.flit_t flit_t;
  flit_t f;
endinterface
interface fb (types t);
  typedef t.flit_t flit_t;
  flit_t f;
endinterface
module top;
  types t();
  fa a(t);
  fb b(t);
  assign a.f = 8'h12; assign b.f = a.f;
endmodule
