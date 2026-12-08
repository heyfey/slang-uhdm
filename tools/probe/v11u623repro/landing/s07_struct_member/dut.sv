typedef struct packed { logic [15:0] f; logic [15:0] h; } s_t;
module top (input s_t a_i, input logic [3:0] b_i, output logic o [2][2]);
  for (genvar g = 0; g < 2; g++) begin : gg
    logic m [2];
    assign m = '{a_i.f[g*4], b_i[0]};
    assign o[g] = m;
  end
endmodule
