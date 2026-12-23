module top(output int o);
  typedef enum logic [1:0] {E0, E3 = 2'b11} e_t;
  localparam p = E3 + 2'b01;
  assign o = p;
endmodule
