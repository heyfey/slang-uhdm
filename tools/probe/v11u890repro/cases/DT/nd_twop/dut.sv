module top(input a, output b);
  parameter P = 2;
  parameter Q = 3;
  wire #(P,Q) w = a;
  assign b = w;
endmodule
