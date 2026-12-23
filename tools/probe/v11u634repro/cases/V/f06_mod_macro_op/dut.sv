`define HI (8-1)
module top(output logic o);
  typedef logic [`HI:0] td_t;
  td_t [1:0] vv;
  assign vv = '0;
  assign o = vv[0][0];
endmodule
