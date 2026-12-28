module top(output logic [7:0] o);
  wire signed [9:0] w1 = 4'shA;
  wire [7:0] w2 = 4'shA;
  wire signed [9:0] w3;
  assign w3 = 4'shA;
  wire [7:0] w4 = 4'sh5;
  wire [7:0] w5 = 3'so7;
  wire [7:0] w6;
  assign w6 = ~4'b0101;
  wire [3:0] w7 = 8'b10100101;
  wire [7:0] w8 = 4'sb1010;
  wire [7:0] w9 = 8'shF0;
  assign o = w2;
endmodule
