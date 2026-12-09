package pk; localparam int W = 8; endpackage
typedef logic [$clog2(pk::W)-1:0] td_t;
module top(output logic o);
  td_t [1:0] vv;
  assign vv = '0;
  assign o = vv[0][0];
endmodule
