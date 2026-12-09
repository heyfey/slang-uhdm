typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
typedef struct packed { l2_t x; logic [1:0] y; } w_t;
module dut (input logic [3:0] i, output w_t o);
  always_comb o = w_t'{x: l2_t'{a: i, b: 4'd0}, y: 2'd1};
endmodule
