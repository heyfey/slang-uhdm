package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
endpackage
module dut (output pk::l2_t o);
  always_comb o = pk::l2_t'{a: 4'd1, b: 4'd2};
endmodule
