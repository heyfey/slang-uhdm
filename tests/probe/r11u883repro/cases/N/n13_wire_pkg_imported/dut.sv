package p;
  typedef struct packed {
    logic [7:0] a;
    logic b;
  } u_t;
endpackage
module t;
  import p::*;
  wire u_t w;
endmodule
