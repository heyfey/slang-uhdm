module t(input logic [8:0] i);
  typedef struct packed {
    logic [7:0] a;
    logic b;
  } u_t;
  wire u_t w;
  assign w = i;
endmodule
