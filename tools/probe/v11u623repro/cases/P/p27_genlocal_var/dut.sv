module top (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    logic [15:0] lv;
    assign lv = a_i[15:0];
    logic [3:0] m [2];
    assign m = '{lv[q*4+1 +: 4], b_i};
    assign o[q] = m;
  end
endmodule
