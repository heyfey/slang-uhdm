package pt;
  typedef logic [8-1:0] td_t;
endpackage
module top(output logic o);
  import pt::*;
  td_t [1:0] vv;
  assign vv = '0;
  assign o = vv[0][0];
endmodule
