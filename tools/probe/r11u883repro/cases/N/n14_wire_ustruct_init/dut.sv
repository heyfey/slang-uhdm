module t;
  typedef struct packed {
    logic [7:0] a;
    logic b;
  } u_t;
  wire u_t w = '{8'd1, 1'b0};
endmodule
