module top(input a, output b);
  specparam SP = 5;
  assign #SP b = a;
endmodule
