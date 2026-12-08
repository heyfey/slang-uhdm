package pk; parameter int PP = 2; parameter int unsigned PU = 3; endpackage
module sub(input logic [3:0] x, output logic [3:0] y); assign y = x; endmodule
module top #(parameter int K = 1, parameter int unsigned KU = 1, parameter logic [7:0] KL = 1,
  parameter integer KI = 1, parameter bit [3:0] KB = 1, parameter KN = 1, parameter int W = 4,
  parameter int KNEG = -1) (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    localparam int L = q*2+1;
    logic m [2];
    assign m = '{a_i[(q*64'h100000000)>>30], b_i[0]};
    assign o[q][0] = {3'b0, m[0]};
  end
endmodule
