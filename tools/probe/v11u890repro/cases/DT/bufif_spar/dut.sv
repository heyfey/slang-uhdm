module top(input a, output b);
  specparam SP = 5;
  bufif1 #SP g (b, a, a);
endmodule
