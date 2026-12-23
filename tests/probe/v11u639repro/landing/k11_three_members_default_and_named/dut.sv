typedef struct packed { logic [3:0] a; logic [1:0] b; logic c; } l3_t;
module dut (output l3_t o);
  always_comb o = l3_t'{a: 4'd1, default: '0};
endmodule
