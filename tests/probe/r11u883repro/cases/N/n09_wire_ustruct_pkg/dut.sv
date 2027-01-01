package p;
  typedef struct {
    logic [7:0] a;
    logic b;
  } u_t;
endpackage
module t;
  wire p::u_t w;
endmodule
