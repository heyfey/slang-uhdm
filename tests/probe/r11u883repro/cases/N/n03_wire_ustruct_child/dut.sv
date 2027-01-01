module c;
  typedef struct {
    logic [7:0] a;
    logic b;
  } u_t;
  wire u_t w;
endmodule
module t;
  c u1();
endmodule
