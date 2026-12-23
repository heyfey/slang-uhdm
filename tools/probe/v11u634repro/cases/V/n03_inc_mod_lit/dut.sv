module top(output logic o);
  `include "td.svh"
  td_t [1:0] vv;
  assign vv = '0;
  assign o = vv[0][0];
endmodule
