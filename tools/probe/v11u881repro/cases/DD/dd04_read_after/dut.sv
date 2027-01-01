module top;
  sub u();
endmodule

module sub;
  parameter P = 5;
  parameter P = 7;
  localparam Q = P + 1;
  wire [P-1:0] w;
endmodule
