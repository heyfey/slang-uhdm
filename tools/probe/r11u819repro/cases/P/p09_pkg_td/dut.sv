package p;
  localparam int unsigned N = 3;
  typedef logic [N<<1:0] w_t;
endpackage
module top (output logic o);
  p::w_t x;
  assign o = x[0];
endmodule
