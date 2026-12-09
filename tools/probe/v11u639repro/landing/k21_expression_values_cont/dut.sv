typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module dut (input logic [3:0] x, input logic [3:0] y, output logic [7:0] o);
  assign o = l2_t'{a: x + 4'd1, b: ~y};
endmodule
