module t(input logic [4:0] v, output logic [4:0] o);
  typedef struct { logic [3:0] a; logic b; } u_t;
  wire u_t w;
  assign w = '{v[4:1], v[0]};
  assign o = {w.a, w.b};
endmodule
