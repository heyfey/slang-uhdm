module top(output logic o);
  localparam int H = 7;
  typedef logic [H:0] td_t;
  td_t [1:0] vv;
  assign vv = '0;
  assign o = vv[0][0];
endmodule
