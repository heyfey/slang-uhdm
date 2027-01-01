module m(input logic [4:0] v, output logic [4:0] o);
  typedef struct packed { logic [3:0] a; logic b; } u_t;
  wire u_t w;
  assign w = v;
  assign o = w;
endmodule
module t(input logic [4:0] v, output logic [4:0] o1, o2);
  m a(.v(v), .o(o1));
  m b(.v(v), .o(o2));
endmodule
