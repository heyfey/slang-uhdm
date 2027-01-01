module t(input logic [4:0] v, output logic [4:0] o);
  typedef struct packed { logic [3:0] a; logic b; } u_t;
  trireg u_t w;
  assign w = v;
  assign o = w;
endmodule
