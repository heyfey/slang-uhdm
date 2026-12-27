module b(input i, output o);
  `include "c.vh"
  assign o = q[1];
endmodule
