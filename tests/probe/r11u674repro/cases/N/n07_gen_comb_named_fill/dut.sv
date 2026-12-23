typedef struct packed { logic [3:0] a; logic b; logic [7:0] c; } s_t;
module top (input logic [3:0] x, output s_t y [2]);
  for (genvar r = 0; r < 2; r++) begin : g
    always_comb y[r] = '{a: x, b: '0, c: '0};
  end
endmodule
