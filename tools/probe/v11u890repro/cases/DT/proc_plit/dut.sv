module top(input a, output b);
  reg r;
  initial begin #(5) r = a; end
endmodule
