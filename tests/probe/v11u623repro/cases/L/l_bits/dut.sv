module top #(parameter int P = $bits(logic [3:0])) (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    logic [3:0] m [2];
    assign m = '{a_i[q+P +: 4], b_i};
    assign o[q] = m;
  end
endmodule
