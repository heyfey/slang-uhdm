module top(input a, output b);
  reg r;
  initial r = #1.5 a;
endmodule
