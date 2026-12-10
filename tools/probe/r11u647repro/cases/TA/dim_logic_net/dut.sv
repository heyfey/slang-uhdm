package p;
  typedef logic [1:0] v_t;
  typedef v_t [1:0] u_t;
endpackage

module top (input logic [3:0] i, output logic o);
  wire p::u_t w;
  assign o = w[0];
endmodule
