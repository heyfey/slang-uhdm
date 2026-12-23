typedef struct packed { logic [3:0] a; logic [3:0] b; } i_t;
typedef struct packed { i_t x; logic [3:0] y; } o_t;
module dut (output o_t o);
  always_comb o = o_t'{x: i_t'{a: 4'd1, b: 4'd2}, y: 4'd3};
endmodule
