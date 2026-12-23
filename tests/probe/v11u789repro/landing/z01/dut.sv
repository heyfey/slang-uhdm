module dut #(parameter int K = 2) (
  input  logic [7:2] a [3][0:1],
  input  logic [1:0][4:0] b [2:5],
  output logic [7:0] o [8]);
  wire [7:0] w0 = $high(a, 1);
  wire [7:0] w1 = $low(a, 2);
  wire [7:0] w2 = $left(a, 3);
  wire [7:0] w3 = $right(a[0][1]);
  wire [7:0] w4 = $high(b[2]);
  wire [7:0] w5 = $low(b, K);
  wire [3:0] w6 = $left(b[3][0]);
  wire [7:0] w7 = $high(a[1]) + $low(b, 3);
  assign o[0] = w0;
  assign o[1] = w1;
  assign o[2] = w2;
  assign o[3] = w3;
  assign o[4] = w4;
  assign o[5] = w5;
  assign o[6] = w6;
  assign o[7] = w7;
endmodule
