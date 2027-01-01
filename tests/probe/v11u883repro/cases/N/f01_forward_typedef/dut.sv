module t(input logic [4:0] v, output logic [4:0] o);
  typedef struct u_t;
  typedef struct packed { logic [3:0] a; logic b; } u_t;
  wire u_t w;
  assign w = v;
  assign o = w;
endmodule
