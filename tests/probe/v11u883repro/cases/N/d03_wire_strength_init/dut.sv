module t(input logic [4:0] v, output logic [4:0] o);
  typedef struct packed { logic [3:0] a; logic b; } u_t;
  wire (strong0, weak1) u_t w = v;
  assign o = w;
endmodule
