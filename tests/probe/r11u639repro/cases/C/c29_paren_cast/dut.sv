typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (input logic [3:0] i, output logic [7:0] o);
  always_comb o = (l2_t'{a: i, default: '0});
endmodule
