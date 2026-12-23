typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (input logic s, input logic [3:0] x, output l2_t o);
  assign o = s ? l2_t'{a: x, default: '0} : l2_t'{default: '1};
endmodule
