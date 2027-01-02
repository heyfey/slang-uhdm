module top(input a, output b);
  real rv;
  reg r;
  initial begin #rv r = a; end
endmodule
