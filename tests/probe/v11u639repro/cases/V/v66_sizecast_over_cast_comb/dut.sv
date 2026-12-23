typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (output logic [7:0] o);
  always_comb o = 8'(l2_t'{a: 4'd1, default: '0});
endmodule
