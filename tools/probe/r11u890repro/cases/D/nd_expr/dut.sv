module top(input a, output b);
  parameter P = 2;
  wire #(P+1) w = a;
  assign b = w;
endmodule
