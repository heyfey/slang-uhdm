module top(input a, output b);
  specparam SP = 5;
  reg r;
  initial begin #SP r = a; end
endmodule
