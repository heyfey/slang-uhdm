package pk; parameter int PP = 2; endpackage
module top #(parameter int K = 1) (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    localparam int L = 3;
    logic [3:0] m [2];
    assign m = '{a_i[pk::PP*q + L + K +: 4], b_i};
    assign o[q] = m;
  end
endmodule
