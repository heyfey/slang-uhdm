module top(input a, output b);
  specparam SP = 5;
  and #SP g (b, a, a);
endmodule
