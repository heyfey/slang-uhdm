module top(input a, output b);
  real rv;
  reg r;
  initial r = #rv a;
endmodule
