package pk; parameter int PP = 2; parameter int unsigned PU = 3; endpackage
module top #(parameter int K = 1, parameter int unsigned KU = 1, parameter logic [7:0] KL = 1,
  parameter integer KI = 1, parameter bit [3:0] KB = 1, parameter KN = 1, parameter int W = 4,
  parameter int KNEG = -1) (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    localparam int L = q*2+1;
    logic [3:0] m [2];
    assign m = '{a_i[(q*64'h100000000)>>30 +: 4], b_i};
    assign o[q] = m;
  end
endmodule
