typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module child (output l2_t o);
  always_comb o = l2_t'{a: 4'd5, b: 4'd6};
endmodule
module dut (output l2_t o, output l2_t p);
  always_comb o = l2_t'{a: 4'd1, b: 4'd2};
  child u(.o(p));
endmodule
