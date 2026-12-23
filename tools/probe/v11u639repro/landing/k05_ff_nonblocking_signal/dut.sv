typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (input logic clk, input logic [3:0] d, output l2_t q);
  always_ff @(posedge clk) q <= l2_t'{a: d, b: 4'd0};
endmodule
