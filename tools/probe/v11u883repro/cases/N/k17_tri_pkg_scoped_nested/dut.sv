package p;
  typedef struct packed { logic [3:0] x; } i_t;
  typedef struct packed { i_t a; logic b; } u_t;
endpackage
module t(input logic [4:0] v, output logic [4:0] o);
  tri p::u_t w;
  assign w = v;
  assign o = w;
endmodule
