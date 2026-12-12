module top #(parameter int K = 2) (output logic [2:0] o [12], output logic o_if, o_mod);
  localparam bit M = K == 2;
  assign o_mod = M;
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit L0 = i == 2;
    localparam bit L1 = (i == 2);
    localparam bit L2 = i != 0;
    localparam bit L3 = i < K;
    localparam bit L4 = (i == 2) ? 1'b1 : 1'b0;
    localparam bit L5 = !(i == 2);
    localparam bit L6 = i == 2 || i == 0;
    localparam logic L7 = i >= 1;
    localparam bit [3:0] L8 = i == 2;
    localparam int L9 = i == 2;
    localparam L10 = i == 2;
    localparam bit L11 = i == K;
    assign o[0][i] = L0; assign o[1][i] = L1; assign o[2][i] = L2; assign o[3][i] = L3;
    assign o[4][i] = L4; assign o[5][i] = L5; assign o[6][i] = L6; assign o[7][i] = L7;
    assign o[8][i] = L8[0]; assign o[9][i] = L9[0]; assign o[10][i] = L10; assign o[11][i] = L11;
  end
  if (K == 2) begin : h
    localparam bit H = K <= 2;
    assign o_if = H;
  end
endmodule
