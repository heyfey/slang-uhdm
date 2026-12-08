module top(input logic [15:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2][2]);
  for (genvar g = 0; g < 2; g++) begin : gg
    for (genvar h = 0; h < 2; h++) begin : hh
      logic [3:0] m [2];
      assign m = '{a_i[g*8+h*4 +: 4], b_i};
      assign o[g][h] = m;
    end
  end
endmodule
