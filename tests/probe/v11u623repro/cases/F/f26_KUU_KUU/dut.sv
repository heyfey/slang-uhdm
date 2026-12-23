module top #(parameter int K = 1, parameter int KM = 2*1, parameter int KA = 1+1, parameter int KS = 3-1,
  parameter int KH = 'h1, parameter int KD = 4'd1, parameter logic [7:0] KL = 1, parameter bit [3:0] KB = 1,
  parameter int KC = $clog2(4), parameter KU = 1, parameter int unsigned KUU = 1)
  (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  localparam int LK = K + 1;
  localparam int LM = K * 2;
  for (genvar q = 0; q < 2; q++) begin : gq
    localparam int L = q*2+1;
    localparam int LA = q+1;
    localparam int LL = 3;
    logic [3:0] m [2];
    assign m = '{a_i[KUU+KUU +: 4], b_i};
    assign o[q] = m;
  end
endmodule
