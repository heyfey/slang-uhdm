module top (input logic [15:0] a_i [2], input logic [3:0] b_i, output logic [3:0] o [2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    logic [3:0] m [2];
    assign m = '{a_i[q][q*4+1 +: 4], b_i};
    assign o[q] = m;
  end
endmodule
