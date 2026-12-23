typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (input logic [7:0] x, output logic [7:0] o);
  assign o = l2_t'{a: 4'(x), default: '0};
endmodule
