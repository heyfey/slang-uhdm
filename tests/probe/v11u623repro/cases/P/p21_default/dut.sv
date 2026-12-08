module top (input logic [127:0] a_i, output logic [3:0] o [2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    logic [3:0] m [2];
    assign m = '{default: a_i[q*4+1 +: 4]};
    assign o[q] = m;
  end
endmodule
