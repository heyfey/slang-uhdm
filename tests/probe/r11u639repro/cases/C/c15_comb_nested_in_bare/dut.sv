typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
typedef struct packed { l2_t x; logic [1:0] y; } w_t;
module dut (output w_t o);
  always_comb o = '{x: l2_t'{a: 4'd1, b: 4'd2}, y: 2'd3};
endmodule
