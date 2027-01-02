module top(input a, output b);
  reg r;
  initial begin #1.5 r = a; end
endmodule
