package pk; localparam int W = 8; endpackage
`define WW pk::W
typedef logic [`WW-1:0] td_t;
module top(output logic o);
  td_t [1:0] vv;
  assign vv = '0;
  assign o = vv[0][0];
endmodule
