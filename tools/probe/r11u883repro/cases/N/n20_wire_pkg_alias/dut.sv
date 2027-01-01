package p;
  typedef struct packed {
    logic [7:0] a;
    logic b;
  } b_t;
  typedef b_t a_t;
endpackage
module t;
  wire p::a_t w;
endmodule
