module t;
  typedef struct packed {
    logic [3:0] x;
  } i_t;
  typedef struct packed {
    i_t a;
    logic b;
  } u_t;
  wire u_t w;
endmodule
