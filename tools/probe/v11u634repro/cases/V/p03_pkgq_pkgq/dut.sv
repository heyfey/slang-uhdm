package pk; localparam int W = 8; endpackage
package pt;
  typedef logic [pk::W-1:0] td_t;
endpackage
module top(output logic o);
  pt::td_t [1:0] vv;
  assign vv = '0;
  assign o = vv[0][0];
endmodule
