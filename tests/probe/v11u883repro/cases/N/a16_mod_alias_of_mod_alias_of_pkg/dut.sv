package p;
  typedef struct packed { logic [3:0] a; logic b; } u_t;
endpackage
module t(input logic [4:0] v, output logic [4:0] o);
  typedef p::u_t v_t;
  typedef v_t w_t;
  wire w_t w;
  assign w = v;
  assign o = w;
endmodule
