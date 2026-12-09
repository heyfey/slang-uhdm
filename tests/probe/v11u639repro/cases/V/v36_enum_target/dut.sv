typedef enum logic [1:0] {R, G, B} col_t;
module dut (output col_t o);
  always_comb o = col_t'(2'd1);
endmodule
