typedef struct packed { logic [3:0] a; logic b; logic [7:0] c; } s_t;
module top (input logic [3:0] x, output s_t y);
  always_comb y = '{a: x, b: 1'b0, c: 8'h0};
endmodule
