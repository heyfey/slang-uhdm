module top(input a, output b);
  parameter P = 2;
  reg r;
  initial r = #(P+1) a;
endmodule
