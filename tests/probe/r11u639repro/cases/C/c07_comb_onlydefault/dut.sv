typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (output logic [7:0] o);
  always_comb o = l2_t'{default: '0};
endmodule
