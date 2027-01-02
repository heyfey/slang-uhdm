module top(input a, output b);
  specparam SP = 5;
  buf #SP g (b, a);
endmodule
