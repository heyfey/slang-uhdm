module top(input a, output b);
  parameter P = 2;
  reg r;
  initial begin #(P) r = a; end
endmodule
