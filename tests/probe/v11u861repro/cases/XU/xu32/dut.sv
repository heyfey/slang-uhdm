module top;
  integer i, s;
  initial for (i = 0; i < 3; i = i + $my_f(1)) s = i;
endmodule
