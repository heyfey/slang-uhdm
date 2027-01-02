module top(input a, output b);
  specparam SP = 5;
  reg r;
  initial r = #SP a;
endmodule
