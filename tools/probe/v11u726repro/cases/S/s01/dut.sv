module lp #(parameter bit [3:0] A = 4'd9, parameter int N = 3, parameter bit [3:0] B = 4'd3)
  (output logic [31:0] o [40]);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam p00 = A + A;
    localparam p01 = A - B;
    localparam p02 = B - A;
    localparam p03 = A * A;
    localparam p04 = A << 2;
    localparam p05 = A >> 1;
    localparam p06 = A <<< 2;
    localparam p07 = A >>> 1;
    localparam p08 = A / B;
    localparam p09 = A % B;
    localparam p10 = A & B;
    localparam p11 = A | B;
    localparam p12 = A ^ B;
    localparam p13 = A ~^ B;
    localparam p14 = A == B;
    localparam p15 = A != B;
    localparam p16 = A < B;
    localparam p17 = A > B;
    localparam p18 = A <= B;
    localparam p19 = A >= B;
    localparam p20 = A === B;
    localparam p21 = A !== B;
    localparam p22 = A && B;
    localparam p23 = A || B;
    localparam p24 = -A;
    localparam p25 = ~A;
    localparam p26 = !A;
    localparam p27 = &A;
    localparam p28 = |A;
    localparam p29 = ^A;
    localparam p30 = ~&A;
    localparam p31 = ~|A;
    localparam p32 = +A;
    localparam p33 = A ** 2;
    localparam p34 = N + i;
    localparam p35 = N - 5;
    localparam p36 = A[0] + A[3];
    localparam p37 = A ==? B;
    localparam p38 = A + 1;
    localparam p39 = 4'd9 + 4'd9;
    assign o[0] = p00; assign o[1] = p01; assign o[2] = p02; assign o[3] = p03; assign o[4] = p04;
    assign o[5] = p05; assign o[6] = p06; assign o[7] = p07; assign o[8] = p08; assign o[9] = p09;
    assign o[10] = p10; assign o[11] = p11; assign o[12] = p12; assign o[13] = p13; assign o[14] = p14;
    assign o[15] = p15; assign o[16] = p16; assign o[17] = p17; assign o[18] = p18; assign o[19] = p19;
    assign o[20] = p20; assign o[21] = p21; assign o[22] = p22; assign o[23] = p23; assign o[24] = p24;
    assign o[25] = p25; assign o[26] = p26; assign o[27] = p27; assign o[28] = p28; assign o[29] = p29;
    assign o[30] = p30; assign o[31] = p31; assign o[32] = p32; assign o[33] = p33; assign o[34] = p34;
    assign o[35] = p35; assign o[36] = p36; assign o[37] = p37; assign o[38] = p38; assign o[39] = p39;
  end
endmodule
module top (output logic [31:0] o0 [40]);
  lp u0 (.o(o0));
endmodule
