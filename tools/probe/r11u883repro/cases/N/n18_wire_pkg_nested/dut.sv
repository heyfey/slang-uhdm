package p;
  typedef struct packed {
    logic [3:0] x;
  } i_t;
  typedef struct packed {
    i_t a;
    logic b;
  } u_t;
endpackage
module t;
  wire p::u_t w;
endmodule
