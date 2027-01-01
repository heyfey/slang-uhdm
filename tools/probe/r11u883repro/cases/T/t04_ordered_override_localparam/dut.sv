module m1;
  localparam L = P + 1;
  parameter P = 0;
endmodule
module t;
  m1 #(3) u();
endmodule
