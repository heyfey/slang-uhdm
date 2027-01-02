module top(input a, output b);
  specparam SP = 5;
  wire #SP w = a;
  assign b = w;
endmodule
