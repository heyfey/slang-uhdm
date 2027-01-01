module t(input logic [4:0] v, output logic [4:0] o);
  typedef struct packed { logic [3:0] a; logic b; } u_t;
  wire u_t w;
  wire u_t x;
  assign w = v;
  assign x = w;
  assign o = x;
endmodule
