module top (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    for (genvar r = 0; r < 2; r++) begin : gr
      logic [3:0] m [2];
      assign m = '{a_i[q*8+r +: 4], b_i};
      assign o[q][r] = m;
    end
  end
endmodule
