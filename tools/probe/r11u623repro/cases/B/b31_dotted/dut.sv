module top(input logic [15:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  typedef struct packed { logic [15:0] f; } s_t;
  s_t sv;
  assign sv.f = a_i;
  for (genvar g = 0; g < 2; g++) begin : gg
    logic [3:0] m [2];
    assign m = '{sv.f[g*4 +: 4], b_i};
    assign o[g] = m;
  end
endmodule
