module m;
  parameter P = 'hA;
  wire [P:0] w;
  reg [3:0] r [0:P];
endmodule
module top;
  m u1();
  m u2();
endmodule
