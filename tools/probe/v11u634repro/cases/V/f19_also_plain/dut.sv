module top(output logic o);
  typedef logic [8-1:0] td_t;
  td_t xx;
  td_t [1:0] vv;
  assign xx = '0;
  assign vv = '0;
  assign o = vv[0][0] ^ xx[0];
endmodule
