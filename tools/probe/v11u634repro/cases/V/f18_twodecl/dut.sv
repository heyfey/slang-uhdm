module top(output logic o);
  typedef logic [8-1:0] td_t;
  td_t [1:0] vv;
  td_t [3:0] ww;
  assign vv = '0;
  assign ww = '0;
  assign o = vv[0][0] ^ ww[0][0];
endmodule
