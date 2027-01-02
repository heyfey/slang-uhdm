module top(input a, output b);
  parameter P = 2;
  reg r;
  initial begin #(P+1) r = a; end
endmodule
