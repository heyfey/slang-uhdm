package p;
  typedef struct packed { logic [3:0] a; logic b; } u_t;
  typedef u_t v_t;
endpackage
module t(input logic [4:0] v, output logic [4:0] o);
  import p::*;
  typedef v_t w_t;
  wire w_t w;
  assign w = v;
  assign o = w;
endmodule
