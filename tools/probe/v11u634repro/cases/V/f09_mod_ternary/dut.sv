module top(output logic o);
  localparam int W = 8;
  typedef logic [(W>4 ? 7 : 3):0] td_t;
  td_t [1:0] vv;
  assign vv = '0;
  assign o = vv[0][0];
endmodule
