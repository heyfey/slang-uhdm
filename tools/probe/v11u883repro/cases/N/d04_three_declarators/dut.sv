module t(input logic [4:0] v, output logic [4:0] o);
  typedef struct packed { logic [3:0] a; logic b; } u_t;
  wire u_t w, x, y;
  assign w = v;
  assign x = w;
  assign y = x;
  assign o = y;
endmodule
