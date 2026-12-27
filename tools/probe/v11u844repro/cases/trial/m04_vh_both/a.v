module a(input i, output o);
  wire bit;
  `include "c.vh"
  assign bit = q[0];
  assign o = bit;
endmodule
