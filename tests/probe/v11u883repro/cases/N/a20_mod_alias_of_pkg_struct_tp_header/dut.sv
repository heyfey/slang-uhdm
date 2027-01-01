package p;
  typedef struct packed { logic [3:0] a; logic b; } u_t;
endpackage
module t #(parameter type T = p::u_t) (input logic [4:0] v, output logic [4:0] o);
  typedef p::u_t v_t;
  wire v_t w;
  assign w = v;
  assign o = w;
endmodule
