typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
typedef struct packed { l2_t x; logic [1:0] y; } w_t;
module dut (output logic [9:0] o);
  always_comb o = w_t'{x: '{a: 4'd1, default: '0}, default: '1};
endmodule
