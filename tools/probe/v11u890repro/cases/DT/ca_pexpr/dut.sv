module top(input a, output b);
  parameter P = 2;
  assign #(P+1) b = a;
endmodule
