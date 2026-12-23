typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (input logic en, output l2_t o);
  always_latch if (en) o = l2_t'{a: 4'd1, b: 4'd2};
endmodule
