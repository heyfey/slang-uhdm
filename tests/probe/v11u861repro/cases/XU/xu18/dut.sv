module top;
  integer s;
  initial for (int i = $my_f(1); i < 3; i++) s = i;
endmodule
