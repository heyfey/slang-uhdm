interface ichild #(parameter type T = logic) ();
  T x;
endinterface
interface ihold #(parameter int W = 2) ();
  typedef struct packed { logic [W-1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  ichild #(.T(s_t)) u ();
endinterface
module dut ();
  ihold #(.W(4)) h ();
endmodule
