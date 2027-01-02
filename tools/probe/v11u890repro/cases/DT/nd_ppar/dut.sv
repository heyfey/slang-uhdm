module top(input a, output b);
  parameter P = 2;
  wire #(P) w = a;
  assign b = w;
endmodule
