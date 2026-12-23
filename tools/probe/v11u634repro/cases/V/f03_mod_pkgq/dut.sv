package pk; localparam int W = 8; endpackage
module top(output logic o);
  typedef logic [pk::W-1:0] td_t;
  td_t [1:0] vv;
  assign vv = '0;
  assign o = vv[0][0];
endmodule
