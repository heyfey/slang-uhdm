typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (output l2_t o);
  always_comb o = l2_t'{2{4'd1}};
endmodule
