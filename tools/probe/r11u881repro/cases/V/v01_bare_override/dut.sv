module sub;
  parameter P = 10;
endmodule

module top;
  parameter Q = 3;
  sub #Q u();
endmodule
