typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (input logic [7:0] x, output logic o);
  always_comb o = (x == l2_t'{a: 4'd1, default: '0}) || (x == l2_t'{b: 4'd2, default: '1});
endmodule
