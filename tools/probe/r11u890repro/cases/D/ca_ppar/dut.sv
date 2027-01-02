module top(input a, output b);
  parameter P = 2;
  assign #(P) b = a;
endmodule
