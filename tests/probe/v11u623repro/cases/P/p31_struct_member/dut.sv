module top (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  typedef struct { logic [3:0] x; logic [3:0] y; } s_t;
  for (genvar q = 0; q < 2; q++) begin : gq
    s_t m;
    assign m = '{x: a_i[q*4+1 +: 4], y: b_i};
    assign o[q] = '{m.x, m.y};
  end
endmodule
