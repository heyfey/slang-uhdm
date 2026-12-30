module top;
  integer i, s;
  undef_mod u();
  initial for (i = u.x; i < 3; i++) s = i;
endmodule
