module top #(parameter int K = 1, parameter int KNEG = -1, parameter int KS = 4'd1, parameter int KX = 4'h1,
  parameter int KP = K, parameter int KC2 = $bits(logic [3:0]), parameter int KR = K*2+1)
  (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    logic [3:0] m [2];
    assign m = '{a_i[(q<<1)+(q<<2) +: 4], b_i};
    assign o[q] = m;
  end
endmodule
