module top(input logic [15:0] a_i, input logic [3:0] b_i, output logic [7:0] o [2]);
  typedef struct packed { logic [3:0] x; logic [3:0] y; } s_t;
  for (genvar g = 0; g < 2; g++) begin : gg
    s_t m;
    assign m = '{x: a_i[g*4 +: 4], y: b_i};
    assign o[g] = m;
  end
endmodule
