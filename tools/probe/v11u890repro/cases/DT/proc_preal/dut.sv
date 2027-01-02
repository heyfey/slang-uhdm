module top(input a, output b);
  reg r;
  initial begin #(0.1) r = a; end
endmodule
